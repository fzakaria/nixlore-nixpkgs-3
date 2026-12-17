From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diylc: 6.12.0 -> 6.13.0
Date: Thu, 17 Dec 2026 19:40:26 +0000
Message-ID: <603901.patch.7e965e4e369b@nixpkgs.nixlore.dev>
In-Reply-To: <603901@nixpkgs.nixlore.dev>
References: <603901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603901/commits/7e965e4e369b027ef62fcfff5abb247c9f73e71b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diylc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diylc/package.nix b/pkgs/by-name/di/diylc/package.nix
index 6bd5f1caecd0..a0fd3e07515e 100644
--- a/pkgs/by-name/di/diylc/package.nix
+++ b/pkgs/by-name/di/diylc/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diylc";
-  version = "6.12.0";
+  version = "6.13.0";
 
   src = fetchurl {
     url = "https://github.com/bancika/diy-layout-creator/releases/download/v${finalAttrs.version}/diylc-${finalAttrs.version}-universal.zip";
-    hash = "sha256-n4JR9jbUcZu7Fx4xFXZsha8Y47qtJvwOnUIXnEeP01Y=";
+    hash = "sha256-6fkTdDgk9DbShW7TMy4ht75QeqWWVroTdHLhU3Vncz0=";
   };
 
   nativeBuildInputs = [
