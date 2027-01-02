From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocelot: 0.5.5 -> 0.5.7
Date: Sat, 02 Jan 2027 07:32:37 +0000
Message-ID: <610470.patch.408534219b62@nixpkgs.nixlore.dev>
In-Reply-To: <610470@nixpkgs.nixlore.dev>
References: <610470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610470/commits/408534219b622eaafbfa3ebf54896baae9021c45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocelot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocelot/package.nix b/pkgs/by-name/oc/ocelot/package.nix
index 62d60a2f9cf4..4058283d9d36 100644
--- a/pkgs/by-name/oc/ocelot/package.nix
+++ b/pkgs/by-name/oc/ocelot/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ocelot";
-  version = "0.5.5";
+  version = "0.5.7";
 
   src = fetchFromGitHub {
     owner = "xrelkd";
     repo = "ocelot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CNfWN88HQrpSEZk4D3X+UXWIt6/4b0tm4i01q5b5E2c=";
+    hash = "sha256-4KXYJextj8Fcp+Mhcz5K4WNrtGOqVU7O2uDKMIhS614=";
   };
 
-  cargoHash = "sha256-nZtONsao5S8P0rCz4X3m48LmK1yRTmGf3TTPa9+ilnI=";
+  cargoHash = "sha256-oz50cf+N/7dP/wGqD0u+Y8nXgrAWNMLIx0qxLLYobXs=";
 
   nativeBuildInputs = [
     installShellFiles
