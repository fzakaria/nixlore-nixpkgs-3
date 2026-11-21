From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-risczero: 3.0.6 -> 3.2.0
Date: Sat, 21 Nov 2026 19:57:12 +0000
Message-ID: <591441.patch.9473510e6635@nixpkgs.nixlore.dev>
In-Reply-To: <591441@nixpkgs.nixlore.dev>
References: <591441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591441/commits/9473510e6635787774f83625bf33095450f9f183
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-risczero/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
index 6b815bf4f579..0a8953a737db 100644
--- a/pkgs/by-name/ca/cargo-risczero/package.nix
+++ b/pkgs/by-name/ca/cargo-risczero/package.nix
@@ -21,18 +21,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-risczero";
-  version = "3.0.6";
+  version = "3.2.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-yhYD2wtkR5ZSZGuFuOEiMYw1xH9e/I17EYFiTaSKZcA=";
+    hash = "sha256-XwyzioZr8pWoc+PoPzh7Ood7x9+V6ciMrOX5iTL2Wkc=";
   };
 
   env = {
     RECURSION_SRC_PATH = src-recursion;
   };
 
-  cargoHash = "sha256-D2TtmGvjffWDesHm1/lnNTZHRB3INfNp2RI/PfHMo2o=";
+  cargoHash = "sha256-AMEDd5bYeUNgHPzXrn5/XvnOY2pG9jdZyfKb29ItCbY=";
 
   nativeBuildInputs = [
     pkg-config
