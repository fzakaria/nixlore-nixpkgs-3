From: "Albin Parou" <nixpkgs@parou.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] diesel-cli: 2.3.14 -> 2.4.1
Date: Tue, 15 Dec 2026 12:49:29 +0000
Message-ID: <602758.patch.b5080e4a963d@nixpkgs.nixlore.dev>
In-Reply-To: <602758@nixpkgs.nixlore.dev>
References: <602758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602758/commits/b5080e4a963d622c7d230d2930c53629d6ad9223
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index 039ff3dad31a..d552d8277a75 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -25,17 +25,17 @@ assert lib.assertMsg (lib.elem true [
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diesel-cli";
-  version = "2.3.14";
+  version = "2.4.1";
 
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     crateName = "diesel_cli";
-    hash = "sha256-kf1vVtcgDnO5jK3kpEcfaokBfeWxrHd8vKPMkVY5MHs=";
+    hash = "sha256-lxXdIEiNevjIwhtp/7JsPC58ZaWMOLkjBfmmj+rIh50=";
   };
 
-  cargoHash = "sha256-u+8QUz0o73BYvzx3n/ZbHr0OExPfJNWLhLe1cu59LPs=";
+  cargoHash = "sha256-9lV7uk3X/NkowRcMb0ukXDWDvdKB5G/C9Q0YVgtlKsI=";
 
   nativeBuildInputs = [
     installShellFiles
