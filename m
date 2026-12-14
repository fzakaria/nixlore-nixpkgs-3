From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] luaPackages.xml2lua: 1.6-2 -> 1.7-0
Date: Mon, 14 Dec 2026 17:03:28 +0000
Message-ID: <602399.patch.d954030f1468@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/d954030f146890c9df8576c41079472835ff1252
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 14dd044b3320..8aad3ced7bc4 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6921,17 +6921,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "xml2lua";
-      version = "1.6-2";
+      version = "1.7-0";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/xml2lua-1.6-2.rockspec";
-          sha256 = "1fh57kv95a18q4869hmr4fbzbnlmq5z83mkkixvwzg3szf9kvfcn";
+          url = "mirror://luarocks/xml2lua-1.7-0.rockspec";
+          sha256 = "0nas5qcay84459n6krn2b2sg4pvbzb5gx8h2r02kr6d4l3idwhf3";
         }).outPath;
       src = fetchFromGitHub {
         owner = "manoelcampos";
         repo = "xml2lua";
-        tag = "v1.6-2";
-        hash = "sha256-4il5mmRLtuyCJ2Nm1tKv2hXk7rmiq7Fppx9LMbjkne0=";
+        tag = "v1.7-0";
+        hash = "sha256-X3W0SjrAraz0jgVGGt9qRDt97xcM7t11Z2m4vdMG0fg=";
       };
 
       disabled = luaOlder "5.1";
