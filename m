From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] cosmic-ext-applet-weather: 0-unstable-2026-11-17 -> 0-unstable-2026-12-16
Date: Sun, 11 Jan 2026 05:17:27 +0000
Message-ID: <478929.patch.02255d5b3216@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/02255d5b3216fdbe0df75a6aece204e2bf400c58
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-applet-weather/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
index dc1d919b5fd9..2e517351cdce 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-weather";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-weather";
-    rev = "55530caf0d9cdcd06138f34114b6868c7c4ba9f1";
-    hash = "sha256-TVjm9GuC7DRngl+pQeNeBHxlRRrDNQEVPfwRA2dyZUk=";
+    rev = "32e41cbcf86b9df2a81365eddbfe2c828afccabe";
+    hash = "sha256-KBtYdNBj5n8OzMfrgjL0sgiV0ckV7I2Y0h2rrlWjMyY=";
   };
 
-  cargoHash = "sha256-3jBksMe2qM7Xy6gOMMCPhHYvcMNIBQVtktB9pR+zuKg=";
+  cargoHash = "sha256-pR3038cvN3bQuGhOuJ0tbjKdfyfnFK1jhvjKm483X4A=";
 
   nativeBuildInputs = [
     libcosmicAppHook
