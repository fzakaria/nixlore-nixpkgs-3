From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxglove-studio: 3.6.1 -> 3.8.0
Date: Sun, 06 Dec 2026 07:59:53 +0000
Message-ID: <598238.patch.a5608cc0bdf2@nixpkgs.nixlore.dev>
In-Reply-To: <598238@nixpkgs.nixlore.dev>
References: <598238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598238/commits/a5608cc0bdf2c58344794b9f1c62db945fbe4add
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
index 9b1c01208656..c86a0142338b 100644
--- a/pkgs/by-name/fo/foxglove-studio/package.nix
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -20,11 +20,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "foxglove-studio";
-  version = "3.6.1";
+  version = "3.8.0";
 
   src = fetchurl {
     url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-${finalAttrs.version}-linux-amd64.deb";
-    hash = "sha256-by+k9A35QKPReAQ1DVUeB1PcRIqWreS3bQhB71HU80U=";
+    hash = "sha256-ZZ7Q+5zCT95MqJL2l9OTRUfx0GXDOULPPHokeISBVPU=";
   };
 
   nativeBuildInputs = [
