From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snowflake-exporter: 0-unstable-2026-12-07 -> 0-unstable-2026-12-28
Date: Sat, 02 Jan 2027 11:31:02 +0000
Message-ID: <610518.patch.9524c96fe7b8@nixpkgs.nixlore.dev>
In-Reply-To: <610518@nixpkgs.nixlore.dev>
References: <610518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610518/commits/9524c96fe7b8b1d8960823db21890cf58a9ed9e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
index 7bf9f65be1a5..ed9562bdaf64 100644
--- a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
@@ -10,18 +10,18 @@ buildGoModule (finalAttrs: {
   pname = "prometheus-snowflake-exporter";
   # No tagged release upstream (only a moving `latest` tag), so pin the commit and
   # use nixpkgs' unstable versioning. Bump the date + rev on update.
-  version = "0-unstable-2026-12-07";
+  version = "0-unstable-2026-12-28";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "snowflake-prometheus-exporter";
-    rev = "a19f1190785d4f0578cd2b5b60d10ce30076a2a0";
-    hash = "sha256-pbE5SRjIiXP+RXK/ijxbjcYdFfH0tCCgvhlwYngSmrA=";
+    rev = "373fb5f825cb9215d0e829cf453d7d90ad2e37fc";
+    hash = "sha256-NLLznvIGeNTiLBXjQbDsKZbltMqv/oCLnyKTCEJCnzo=";
   };
 
-  vendorHash = "sha256-EaXWtxxLIZw2D727WQV9IN/IUPmXP7zg9NSRsmNX8Ts=";
+  vendorHash = "sha256-vfocNnDREM4l/Gi7GUDFn3X/Uffrtyc/s7ybrsCTfa8=";
 
   ldflags = [
     "-s"
