From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.rmv-card: 0-unstable-2023-10-09 -> 0-unstable-2026-12-16
Date: Thu, 17 Dec 2026 06:39:56 +0000
Message-ID: <603527.patch.47f2203a39dc@nixpkgs.nixlore.dev>
In-Reply-To: <603527@nixpkgs.nixlore.dev>
References: <603527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603527/commits/47f2203a39dcd9f661d3c2ba2a382f68b91ea37b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/rmv-card/package.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix
index 16519311cb11..e240ea64acfe 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "rmv-card";
-  version = "0-unstable-2023-10-09";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "custom-cards";
     repo = "rmv-card";
-    rev = "b0b2af1565bb69b8d304285cae163cb15883c9ab";
-    hash = "sha256-9chkS4wqkeNqeYGWdG00bwJOdDbsI+9VwWWfH+5TJoY=";
+    rev = "55d191aa0e24d0502dd6380eb44263b709456e12";
+    hash = "sha256-BdE31ew8+XjsNncNWw+Q7DaRhk69U83UUCgTt1VEhtc=";
   };
 
   dontBuild = true;
