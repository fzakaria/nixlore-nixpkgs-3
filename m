From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-concentratord: 4.7.1 -> 4.7.2
Date: Fri, 18 Dec 2026 12:04:07 +0000
Message-ID: <604183.patch.52affcae9bc6@nixpkgs.nixlore.dev>
In-Reply-To: <604183@nixpkgs.nixlore.dev>
References: <604183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604183/commits/52affcae9bc62ca994b75af4f1fd6c4883498cae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-concentratord/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
index a41039fb00cc..9753374e09cc 100644
--- a/pkgs/by-name/ch/chirpstack-concentratord/package.nix
+++ b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chirpstack-concentratord";
-  version = "4.7.1";
+  version = "4.7.2";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-concentratord";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-icvbZjqsDf/RLiDUyx0lQKRVHFh6FNxkLVkv9kckDBc=";
+    hash = "sha256-tCyYNl0aKXyDm9C4NlkLl1f4RnRVhwY9A3K2pFlrtGc=";
   };
 
-  cargoHash = "sha256-iJhNaXv5a8+9TZJGLdKZdq1VFE09w0L/05V1y6kabN0=";
+  cargoHash = "sha256-/z5X1coDNwITbTyh6lZlREb/saNOKm/QuQGTppuSsBs=";
 
   buildInputs = [
     libloragw-2g4
