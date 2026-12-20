From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: 0.27.1 -> 0.28.0
Date: Sun, 20 Dec 2026 07:12:09 +0000
Message-ID: <604957.patch.f9dff238d8cd@nixpkgs.nixlore.dev>
In-Reply-To: <604957@nixpkgs.nixlore.dev>
References: <604957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604957/commits/f9dff238d8cdb4919bcef9b697d3d5b0fa05fe08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipcat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 62a474f2181c..54ce6c24c12c 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipcat";
-  version = "0.27.1";
+  version = "0.28.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "xrelkd";
     repo = "clipcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mezlujoJx95FZsupNcis+sRfKU3sXSc8MGZEIRxm/uQ=";
+    hash = "sha256-xeaMe6bagdCazFAqkEPiYiwNXgIevawJiEccsu6e0js=";
   };
 
-  cargoHash = "sha256-iColBZKTNb2QWPK0QnkbA5dpvqBMv5zOjbKs1KmQ7Ks=";
+  cargoHash = "sha256-LW7alk356apul+H+gHxKXeLB3wNb1z4nOw0t4U53Oeg=";
 
   nativeBuildInputs = [
     protobuf
