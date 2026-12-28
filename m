From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lualogging: 1.8.2-1 -> 1.8.3-1
Date: Mon, 28 Dec 2026 11:16:34 +0000
Message-ID: <608420.patch.c2945890e944@nixpkgs.nixlore.dev>
In-Reply-To: <608420@nixpkgs.nixlore.dev>
References: <608420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608420/commits/c2945890e9449708532b8cccef226c1612d693a5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8aad3ced7bc4..478d9c19ddac 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -3578,17 +3578,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lualogging";
-      version = "1.8.2-1";
+      version = "1.8.3-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lualogging-1.8.2-1.rockspec";
-          sha256 = "164c4xgwkv2ya8fbb22wm48ywc4gx939b574r6bgl8zqayffdqmx";
+          url = "mirror://luarocks/lualogging-1.8.3-1.rockspec";
+          sha256 = "1sl67qdm885wygcsan0vaymzx475mlyndv5dpgl10rg47ja2c6g3";
         }).outPath;
       src = fetchFromGitHub {
         owner = "lunarmodules";
         repo = "lualogging";
-        tag = "v1.8.2";
-        hash = "sha256-RIblf2C9H6Iajzc9aqnvrK4xq8FAHq9InTO6m3aM5dc=";
+        tag = "v1.8.3";
+        hash = "sha256-4n6mhx6QXEegjovEhQPoWF0D8NwrkpHBHA8yWzfzWqY=";
       };
 
       propagatedBuildInputs = [ luasocket ];
