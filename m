From: "ceridwen15" <me@cdwn.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xroar: 1.13.0.dev -> 1.14.0.dev
Date: Fri, 18 Dec 2026 09:41:23 +0000
Message-ID: <604127.patch.9cec6072b47f@nixpkgs.nixlore.dev>
In-Reply-To: <604127@nixpkgs.nixlore.dev>
References: <604127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604127/commits/9cec6072b47f25a13076267130632ce9c321c511
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xroar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xroar/package.nix b/pkgs/by-name/xr/xroar/package.nix
index 80d0cc0f2d40..2c42777485d5 100644
--- a/pkgs/by-name/xr/xroar/package.nix
+++ b/pkgs/by-name/xr/xroar/package.nix
@@ -17,15 +17,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xroar";
-  version = "1.13.0.dev-unstable-2026-08-07";
+  version = "1.14.0.dev-unstable-2026-12-07";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://www.6809.org.uk/git/xroar.git";
-    rev = "190788e71ae63a4ca44f4e6e66f907852aaf26bb";
-    hash = "sha256-GMOh7EQT7u4JeRnIHaSIZqgTTWK4s/3jXtNscGuOm5w=";
+    rev = "0b5fe36a6ec37b984fa483f5d63293492ded5c72";
+    hash = "sha256-gN4pjccLwZQz0OsvkMFECP0WAPuPmYkFq9rR/66see0=";
   };
 
   nativeBuildInputs = [
