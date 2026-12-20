From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-weather: 0-unstable-2026-11-17 -> 0-unstable-2026-12-16
Date: Sun, 20 Dec 2026 09:05:21 +0000
Message-ID: <604992.patch.d96b8480227d@nixpkgs.nixlore.dev>
In-Reply-To: <604992@nixpkgs.nixlore.dev>
References: <604992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604992/commits/d96b8480227daccd9edba90ad8d2ffc7e8225a80
X-GitHub-Login: r-ryantm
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
