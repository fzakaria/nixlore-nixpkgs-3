From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] luaPackages.lua-resty-session: 4.5.0-1 -> 4.5.1-1
Date: Mon, 14 Dec 2026 17:03:22 +0000
Message-ID: <602399.patch.522cce4280af@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/522cce4280afc421bd7e2d4e34c247d1afab48f1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index b342ce8e81c1..7c75dd2b52f9 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2629,17 +2629,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lua-resty-session";
-      version = "4.5.0-1";
+      version = "4.5.1-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lua-resty-session-4.5.0-1.rockspec";
-          sha256 = "1bb9ij6qgwmymiiydj43nsn2x35hchhi1n801wc4ncaxiyv5fhda";
+          url = "mirror://luarocks/lua-resty-session-4.5.1-1.rockspec";
+          sha256 = "1c2m63rpmph76wisfg0mfkwmzicr4iklh88dxrrwv9k6xjmijh70";
         }).outPath;
       src = fetchFromGitHub {
         owner = "bungle";
         repo = "lua-resty-session";
-        tag = "v4.5.0";
-        hash = "sha256-nmPMpmFYE+H3FssRHFan25fKAomM/KSHno6fmrzi+XA=";
+        tag = "v4.5.1";
+        hash = "sha256-/Y/66gy1BhyQCxwsPBTLjwEN4mDXcVxNpFVH3gnYYUk=";
       };
 
       disabled = luaOlder "5.1";
