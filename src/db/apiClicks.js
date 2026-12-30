import {UAParser} from "ua-parser-js";
import supabase from "./supabase";

// export async function getClicks() {
//   let {data, error} = await supabase.from("clicks").select("*");

//   if (error) {
//     console.error(error);
//     throw new Error("Unable to load Stats");
//   }

//   return data;
// }

export async function getClicksForUrls(urlIds) {
  const {data, error} = await supabase
    .from("clicks")
    .select("*")
    .in("url_id", urlIds);

  if (error) {
    console.error("Error fetching clicks:", error);
    return null;
  }

  return data;
}

export async function getClicksForUrl(url_id) {
  const {data, error} = await supabase
    .from("clicks")
    .select("*")
    .eq("url_id", url_id);

  if (error) {
    console.error(error);
    throw new Error("Unable to load Stats");
  }

  return data;
}

const parser = new UAParser();

export const storeClicks = async ({id, originalUrl}) => {
  try {
    const device = parser.getResult().device.type || "desktop";

    let city = "Unknown";
    let country = "Unknown";
    try {
      const response = await fetch("https://ipapi.co/json", {
        signal: AbortSignal.timeout(3000),
      });
      const location = await response.json();
      city = location.city || city;
      country = location.country_name || country;
    } catch (error) {
      console.error("Location lookup failed:", error);
    }

    await supabase.from("clicks").insert({url_id: id, city, country, device});
  } catch (error) {
    console.error("Error recording click:", error);
  } finally {
    // Redirect even if the statistics could not be saved
    window.location.href = originalUrl;
  }
};
