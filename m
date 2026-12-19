From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samplv1: add eymeric as maintainer
Date: Sat, 19 Dec 2026 11:39:20 +0000
Message-ID: <604615.patch.39579e739965@nixpkgs.nixlore.dev>
In-Reply-To: <604615@nixpkgs.nixlore.dev>
References: <604615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604615/commits/39579e739965b58d8976c3a83da5c2fb26a96712
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samplv1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samplv1/package.nix b/pkgs/by-name/sa/samplv1/package.nix
index 45eacb64b8ee..6e4d4213a872 100644
--- a/pkgs/by-name/sa/samplv1/package.nix
+++ b/pkgs/by-name/sa/samplv1/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://samplv1.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.eymeric ];
   };
 })
