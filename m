From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] luaPackages.fallo: 2.3.0-1-8bbbcd6b3db8c10ed68f51c2c6d79af99e5feed7 -> 2.3.0-1
Date: Mon, 14 Dec 2026 17:03:19 +0000
Message-ID: <602399.patch.b97fee06eea6@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/b97fee06eea6485d4a5342316020d5c5c2209326
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NTBBloodbath/fallo/tree/v2.3.0
---
 pkgs/development/lua-modules/generated-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index e612786eb305..5b89a379f628 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -936,7 +936,7 @@ final: prev: {
       src = fetchFromGitHub {
         owner = "NTBBloodbath";
         repo = "fallo";
-        rev = "8bbbcd6b3db8c10ed68f51c2c6d79af99e5feed7";
+        tag = "v2.3.0";
         hash = "sha256-KW3vzjAd68Q13v2OZoQIzNUj9/qhYh1Ve5dBIG+yuV0=";
       };
 
