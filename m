From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] luaPackages.rustaceanvim: 9.2.3-2 -> 9.2.4-2
Date: Mon, 14 Dec 2026 17:03:23 +0000
Message-ID: <602399.patch.9fcebfb42407@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/9fcebfb42407c2a10b99a4b5c8778ee5a21b2735
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mrcjkb/rustaceanvim/compare/v9.2.3...v9.2.4
---
 pkgs/development/lua-modules/generated-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index fe91b11541a7..39ed053f35e1 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5975,21 +5975,21 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "rustaceanvim";
-      version = "9.2.3-2";
+      version = "9.2.4-2";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/rustaceanvim-9.2.3-2.rockspec";
-          sha256 = "0m568a86bkmi3ayam1myadb3pwzjjpanr8m0gnvzwanp1lqly01s";
+          url = "mirror://luarocks/rustaceanvim-9.2.4-2.rockspec";
+          sha256 = "1wx9ar5w322cb4m6l4374iiba5wdgkl5dy3yrh43gzqis9z2h4hs";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.3.zip";
-        sha256 = "0x30rcqr5fhran6ryz0kc9s1806gydifz4byxdcj9yy3hh49nvlm";
+        url = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.4.zip";
+        sha256 = "155cpb8qxvx8qj3f6psrgsfbb7kwrv095r65hwjczar33jf81psc";
       };
 
       disabled = lua.luaversion != "5.1";
 
       meta = {
-        homepage = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.3.zip";
+        homepage = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.4.zip";
         maintainers = with lib.maintainers; [ mrcjkb ];
         license = lib.licenses.gpl2Only;
         description = "🦀 Supercharge your Rust experience in Neovim! A heavily modified fork of rust-tools.nvim";
