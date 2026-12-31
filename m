From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottom: 0.16.0 -> 0.16.1
Date: Thu, 31 Dec 2026 19:33:57 +0000
Message-ID: <609929.patch.1e4ad922d877@nixpkgs.nixlore.dev>
In-Reply-To: <609929@nixpkgs.nixlore.dev>
References: <609929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609929/commits/1e4ad922d87745c93c558130c19f09412453afb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index c5e72eb3f57d..ef5893bae6c6 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bottom";
-  version = "0.16.0";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "ClementTsang";
     repo = "bottom";
     tag = finalAttrs.version;
-    hash = "sha256-cYDqVHf2BjhDGnqzhDnK6gXEcNsEVih6MW0X3j832xU=";
+    hash = "sha256-TFOOu+CEYWAv9VqL9V4MkEYVJhwX/vUsu54vVVeNj3E=";
   };
 
-  cargoHash = "sha256-Bn3l9b122R8L1Q/ygHQbU2APbDNElLmeP9tH/89TKnU=";
+  cargoHash = "sha256-XvcO4ONsd82B0mX4CKWh86dYGh1Uj9v8VyEO8S08bFE=";
 
   nativeBuildInputs = [
     autoAddDriverRunpath
