import type { NextConfig } from "next";

// The site is one static page plus the banner/logo images that outreach emails load from /images.
// It is exported as plain files and served by Caddy (see Dockerfile), so no Node/Next server has to
// stay running on Railway, which bills by memory.
const nextConfig: NextConfig = {
  output: "export",
  images: { unoptimized: true },
};

export default nextConfig;
