From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocksndiamonds: 4.4.2.4 -> 4.4.3.0
Date: Wed, 23 Dec 2026 00:55:21 +0000
Message-ID: <606227.patch.2950b970a63a@nixpkgs.nixlore.dev>
In-Reply-To: <606227@nixpkgs.nixlore.dev>
References: <606227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606227/commits/2950b970a63a0903dfcb49b51a6b185f4a493aaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksndiamonds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocksndiamonds/package.nix b/pkgs/by-name/ro/rocksndiamonds/package.nix
index dc0ec2f80aa2..540fd0d76332 100644
--- a/pkgs/by-name/ro/rocksndiamonds/package.nix
+++ b/pkgs/by-name/ro/rocksndiamonds/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksndiamonds";
-  version = "4.4.2.4";
+  version = "4.4.3.0";
 
   src = fetchurl {
     url = "https://www.artsoft.org/RELEASES/linux/rocksndiamonds/rocksndiamonds-${finalAttrs.version}-linux.tar.gz";
-    hash = "sha256-WevciYWSORmj88186y6aBzyltHVf/aD5CPS/SYvGH5k=";
+    hash = "sha256-alVLjK/LJlxF9r2D9V/bZCJh6YrNqKsVVZYlxlrDD+c=";
   };
 
   desktopItems = [
