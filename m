From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 10.0.8 -> 10.0.9
Date: Thu, 24 Dec 2026 23:01:31 +0000
Message-ID: <607079.patch.76ccd74e8c16@nixpkgs.nixlore.dev>
In-Reply-To: <607079@nixpkgs.nixlore.dev>
References: <607079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607079/commits/76ccd74e8c167aeb6d46cda66ced9220d036c2af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8ffd4265cf404ea0c1415f4c87cb9ef2a0dad00)
---
 pkgs/by-name/ki/kicad/versions.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 8de29e0494fc..8cc3ae4076af 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -3,23 +3,23 @@
 {
   "kicad" = {
     kicadVersion = {
-      version = "10.0.8";
+      version = "10.0.9";
       src = {
-        rev = "7aca893cfa151bbf2f04375b686d1b905d583e56";
-        sha256 = "10maf48hvl3mc5rbhwyaiv9ig6pslyj9xzn7xxas1rpdyd22vmjm";
+        rev = "b854b8ab171e8af99e12fafe178829021eec0042";
+        sha256 = "1vy3ywigwi5b0d54g20h8yqbizrlfcsc9dxa9v5bz66xp43wdg5j";
       };
     };
     libVersion = {
-      version = "10.0.8";
+      version = "10.0.9";
       libSources = {
-        symbols.rev = "402e704beb3ed5d6d15f689d31a3273fdce7240f";
-        symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
-        templates.rev = "8adfc177a031f82bd3a6ad20aa08c68f7ab0a06b";
+        symbols.rev = "9cadaba5b0e1e2cb930d345b04ff95c14cea961d";
+        symbols.sha256 = "1w41y51znq0dqvvl6hknvc1bmr1whf0q3lhyih97zm49nmvz410v";
+        templates.rev = "efba354770a1c00e1e4d4f5216a03831c358f918";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "99694033651ae651ef44771b0755ebb4c81d63b9";
-        footprints.sha256 = "16fjhdnzwigabr8kh0cm1kgxqy8hcmzdkmaayzb18y1fcax7fda1";
-        packages3d.rev = "52b42dcd8b733a0ac3f1630343058f235e93a3bb";
-        packages3d.sha256 = "10ipxri2qxjhsd1rhy8q9mra8ws5545bb7prniw8wyinxg2s8v7f";
+        footprints.rev = "00895ad91daaad4927cd5e4ac2b8f36ff251f2f6";
+        footprints.sha256 = "0qiql3ih53gr69id4s49f927vcnx8wxn0zg2d3ccl2qghfdjwkk4";
+        packages3d.rev = "c2c18beda8d5077a610b6b5d9c21f0a245a0eb9b";
+        packages3d.sha256 = "0q01c2zxsbrlwq3naz77axbi41a1z4imscv9q09j81wbmvb8kl06";
       };
     };
   };
