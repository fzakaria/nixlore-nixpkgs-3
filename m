From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] luaPackages.lze: 0.13.0-1 -> 0.13.1-1
Date: Mon, 14 Dec 2026 17:03:22 +0000
Message-ID: <602399.patch.91d747b413e0@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/91d747b413e0513936bd77622978db80948e06ca
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BirdeeHub/lze/compare/v0.13.0...v0.13.1
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 61d7866d04be..fe91b11541a7 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4593,15 +4593,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lze";
-      version = "0.13.0-1";
+      version = "0.13.1-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lze-0.13.0-1.rockspec";
-          sha256 = "03l1855f97xm7hwjqrwwy85zyfjk9rgpmbm9v2lx7npbi118xmgp";
+          url = "mirror://luarocks/lze-0.13.1-1.rockspec";
+          sha256 = "1llk34hf3n8wvppdncbbrkw0hj0j0h22wv2v8abghmhyi7s81xpr";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/BirdeeHub/lze/archive/v0.13.0.zip";
-        sha256 = "012ay0kcbwz3wyh9nqhnb2rnadnz7bxkbi47zbzvfnshz6m7z3z6";
+        url = "https://github.com/BirdeeHub/lze/archive/v0.13.1.zip";
+        sha256 = "0q6g6f9nprm0q2n7zyq19nvc5r31avxi0hw5gvb11cldy20qj9wf";
       };
 
       disabled = luaOlder "5.1";
