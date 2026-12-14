From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] luaPackages.rocks-nvim: 2.49.1-1 -> 2.50.0-1
Date: Mon, 14 Dec 2026 17:03:26 +0000
Message-ID: <602399.patch.b68752d4a308@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/b68752d4a3089bcc0a60969ef4eb18db038ddfca
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index f58c7315f643..4d609bb3f084 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5891,15 +5891,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "rocks.nvim";
-      version = "2.49.1-1";
+      version = "2.50.0-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/rocks.nvim-2.49.1-1.rockspec";
-          sha256 = "06vg9ginivdiryk79xn9n2d5b13dlral9snqf4hhn3jk4yvgw2j9";
+          url = "mirror://luarocks/rocks.nvim-2.50.0-1.rockspec";
+          sha256 = "0mywckzyd8hn0yzzhzw0zdarhp5l4w1d1yvg95fgk2f64xs9vyz6";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/lumen-oss/rocks.nvim/archive/v2.49.1.zip";
-        sha256 = "1d7v32jvmn5jrf63m9wlcy2qwvd0yykllr0yiw5j75srr7ij40wl";
+        url = "https://github.com/lumen-oss/rocks.nvim/archive/v2.50.0.zip";
+        sha256 = "115nk4f72y54rd984w90rd5dbbf0bqnanzfymv91jq20gb2zz6k6";
       };
 
       disabled = lua.luaversion != "5.1";
