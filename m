From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: 2.8.6 -> 2.8.7
Date: Sat, 02 Jan 2027 01:10:36 +0000
Message-ID: <610389.patch.913bc9112c07@nixpkgs.nixlore.dev>
In-Reply-To: <610389@nixpkgs.nixlore.dev>
References: <610389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610389/commits/913bc9112c07ff84c97170a68d838635a494996b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dar/package.nix b/pkgs/by-name/da/dar/package.nix
index c01e349264c6..217d33fb8749 100644
--- a/pkgs/by-name/da/dar/package.nix
+++ b/pkgs/by-name/da/dar/package.nix
@@ -21,12 +21,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.8.6";
+  version = "2.8.7";
   pname = "dar";
 
   src = fetchzip {
     url = "mirror://sourceforge/dar/dar-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-wO2W/iZwbaytduQE8DOGtgLXd92nm8CGafZaoygwRJY=";
+    sha256 = "sha256-5HhiFknTHwLqIqNvxmPaFrkcIaNbW9mGtmJBGBwkNdk=";
   };
 
   outputs = [
