From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-pages: 6.20 -> 6.21
Date: Sun, 20 Dec 2026 11:03:21 +0000
Message-ID: <605024.patch.b1f3beee5edd@nixpkgs.nixlore.dev>
In-Reply-To: <605024@nixpkgs.nixlore.dev>
References: <605024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605024/commits/b1f3beee5edd9bd9fcf0a6800f6b6b612b8b06ac
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHanges: https://lore.kernel.org/linux-man/ayckpORvJkLy9Pdh@devuan/
---
 pkgs/by-name/ma/man-pages/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index b0a0c8bcdf82..4ebcddbd6c43 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "man-pages";
-  version = "6.20";
+  version = "6.21";
 
   # `man` is first: most people installing `man-pages` want man pages.
   # The binaries could be split to a separate package (as upstream suggests),
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://kernel/linux/docs/man-pages/man-pages-${finalAttrs.version}.tar.xz";
-    hash = "sha256-GA8NFqIULdlnF2CsCv6tzCXoYfaV60ICk+EgaofKCD8=";
+    hash = "sha256-B0tAdgx8+a1cjCbpJhZDXUM4cKXXjLr2JpruoRuDOqY=";
   };
 
   # See https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/tree/man/man7/man.7,
