From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] luaPackages.lz-n: 3.2.0-1 -> 3.2.1-1
Date: Mon, 14 Dec 2026 17:03:21 +0000
Message-ID: <602399.patch.b7049ee702a9@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/b7049ee702a900490d083b5235372bac33eb9fc6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lumen-oss/lz.n/compare/v3.2.0...v3.2.1
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 3402ade54e2b..61d7866d04be 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4558,15 +4558,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lz.n";
-      version = "3.2.0-1";
+      version = "3.2.1-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lz.n-3.2.0-1.rockspec";
-          sha256 = "0zxnkzwy0jnvl4svl0196as7qj9wk48rx6g442qa3nzhbnjfpzd7";
+          url = "mirror://luarocks/lz.n-3.2.1-1.rockspec";
+          sha256 = "0gvfdi9q05g8jra3izd64c4bnqjijmg37s8hm51pxzgais90xbl1";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/lumen-oss/lz.n/archive/v3.2.0.zip";
-        sha256 = "1j3xf4p0b0qcpzn5j6rfllcr97k1bq412pf97cb0r58jfwlnp22h";
+        url = "https://github.com/lumen-oss/lz.n/archive/v3.2.1.zip";
+        sha256 = "0a7bsy7fk101anbh0m2rrmpxd1g23hylb466s1bz7r0kfma522ar";
       };
 
       disabled = lua.luaversion != "5.1";
