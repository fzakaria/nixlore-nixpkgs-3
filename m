From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] luaPackages.fallo: 2.3.0-1-8bbbcd6b3db8c10ed68f51c2c6d79af99e5feed7 -> 2.3.0-1
Date: Mon, 21 Dec 2026 23:13:17 +0000
Message-ID: <605757.patch.682db1428c18@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/682db1428c1839d2a9102f9b50d27958316e5b7b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
