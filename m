From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avbroot: 3.41.0 -> 3.41.1
Date: Tue, 22 Dec 2026 12:09:04 +0000
Message-ID: <605963.patch.c208d2d71be2@nixpkgs.nixlore.dev>
In-Reply-To: <605963@nixpkgs.nixlore.dev>
References: <605963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605963/commits/c208d2d71be255183c24426acedb8578f5c37f65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avbroot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
index dc1a6faf2059..0aa1654137de 100644
--- a/pkgs/by-name/av/avbroot/package.nix
+++ b/pkgs/by-name/av/avbroot/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "avbroot";
-  version = "3.41.0";
+  version = "3.41.1";
 
   src = fetchFromGitHub {
     owner = "chenxiaolong";
     repo = "avbroot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RPNOztqMxs2g9D82+Xa3CoiMSnSCBpbU/HKDCGUXjXQ=";
+    hash = "sha256-8TcayAKmmHDreQHELibELA7aXL5Txb4ehQk3JUvkfQQ=";
   };
 
-  cargoHash = "sha256-+hH5gfYq/Sr6D2Gze2eo5m3I22xdLhXHH3N48wZam6I=";
+  cargoHash = "sha256-Mnm238uyo3I/nzPgUghO7Y3aovopjBnZ/jlPKJ/jhu8=";
 
   nativeBuildInputs = [
     pkg-config
