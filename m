From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] luaPackages.lze: 0.13.0-1 -> 0.13.1-1
Date: Mon, 14 Dec 2026 17:03:25 +0000
Message-ID: <602399.patch.7e91d482f81e@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/7e91d482f81e3ad2a360079a9b106372771d14a2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index f38f2a1c9557..f58c7315f643 100644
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
