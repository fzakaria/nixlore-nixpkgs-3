From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] solidcraft: 0.59.0 -> 0.68.0
Date: Sun, 20 Dec 2026 08:36:28 +0000
Message-ID: <604980.patch.e09318524c0f@nixpkgs.nixlore.dev>
In-Reply-To: <604980@nixpkgs.nixlore.dev>
References: <604980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604980/commits/e09318524c0fba6b20f569646e7fbee5a94c7671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220083628.nBTMRgL8OqPnHXpr-EspctNlcwxTocfzTOikM4G25rw@z>

---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index d9c236f99a65..49c4386873a8 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.59.0";
+  version = "0.68.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G7qFrCPsZ4dGlEP0qek6mrN+VYXfPp7cxQEdXaAYqxY=";
+    hash = "sha256-EUgI8YfxilFTYCVOMmcLcLpCk7wAlPQDVDIUxtFF8d8=";
   };
 
-  cargoHash = "sha256-nTeRaXDk4WztDugORFFl7IFCZC/gJ0nsvosceA85IfY=";
+  cargoHash = "sha256-QVLpYqdWjhQEkOLWOBn/b7FiaSc3kEPQFHATlNgPzgA=";
 
   cargoBuildFlags = [
     "-p"
