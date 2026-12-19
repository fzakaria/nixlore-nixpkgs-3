From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfait: 1.2.1 -> 1.2.3
Date: Sat, 19 Dec 2026 19:57:57 +0000
Message-ID: <604775.patch.da0eacd16c9d@nixpkgs.nixlore.dev>
In-Reply-To: <604775@nixpkgs.nixlore.dev>
References: <604775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604775/commits/da0eacd16c9d0d721180e081c73a0064462aea25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
index 6b3539ae995c..42051586b502 100644
--- a/pkgs/by-name/cf/cfait/package.nix
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -21,14 +21,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cfait";
-  version = "1.2.1";
+  version = "1.2.3";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "trougnouf";
     repo = "cfait";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y5O6+bsfoNC52+YTgptfH8Rv7IORN/m2MwzXh39ofXk=";
+    hash = "sha256-jDr0z5Z+CWuhzYS1WwNjnBbZLA5onjpvbshnqzzcYk8=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
-  cargoHash = "sha256-t+Ppfw+Zx1fXOksm9IXxrvR6Qoy9bhuEVGtcwrTwD00=";
+  cargoHash = "sha256-xQN6lLC3qS5tUcBtO8wuJGyRiXpOu+O4tTTr0hPXneA=";
   buildFeatures = [ "gui" ];
 
   outputs = [
