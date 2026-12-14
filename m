From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] luaPackages.fzf-lua: 0.0.2786-1 -> 0.0.2791-1
Date: Mon, 14 Dec 2026 17:03:20 +0000
Message-ID: <602399.patch.a1449c628920@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/a1449c62892018439c6aef32548867e9153312e6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ibhagwan/fzf-lua/compare/ab9617d6f61075aec53d648416d61aa9c0b1f8cf...95fc5ce26f6be47d54817574589f91c3306dbbe2
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 5b89a379f628..3402ade54e2b 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1140,15 +1140,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "fzf-lua";
-      version = "0.0.2786-1";
+      version = "0.0.2791-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/fzf-lua-0.0.2786-1.rockspec";
-          sha256 = "1l9b90v62vlc78w58vdf9gcz8saxbp6dmp6s8zwwgqlx9p8x8hbz";
+          url = "mirror://luarocks/fzf-lua-0.0.2791-1.rockspec";
+          sha256 = "03nw3pa4pvwmqm1xjqcn4822n1jpbzzsr07jxx4znsi66afq83zj";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/ibhagwan/fzf-lua/archive/ab9617d6f61075aec53d648416d61aa9c0b1f8cf.zip";
-        sha256 = "04n5m10nc6xcijpqvr31p5p858wdl2wpa81lq6cy87rmczn6si2i";
+        url = "https://github.com/ibhagwan/fzf-lua/archive/95fc5ce26f6be47d54817574589f91c3306dbbe2.zip";
+        sha256 = "0nd6vh2spr416qbzqjh4j5v66wssnxj8rnp8l1vxz1vx4g8fkfnk";
       };
 
       disabled = luaOlder "5.1";
