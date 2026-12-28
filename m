From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lux-cli: update description
Date: Mon, 28 Dec 2026 20:02:11 +0000
Message-ID: <608637.patch.b3dd0e92a91f@nixpkgs.nixlore.dev>
In-Reply-To: <608637@nixpkgs.nixlore.dev>
References: <608637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608637/commits/b3dd0e92a91fe9f702a3a68dede9f7dccee9eb7c
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index a41b8327b52e..533df3b20555 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -99,9 +99,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    description = "Luxurious package manager for Lua";
+    description = "Luxurious package manager for Lua and Luau";
     longDescription = ''
-      A modern package manager for Lua.
+      A modern package manager for Lua and Luau.
       compatible with luarocks.org and the Rockspec specification,
       with first-class support for Nix and Neovim.
     '';
