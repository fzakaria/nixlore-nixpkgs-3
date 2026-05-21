From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] rdocker: fix version date
Date: Thu, 21 May 2026 14:28:25 +0000
Message-ID: <522675.patch.e68d0086602b@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/e68d0086602b4b41caa2364288f5ee31aa7724e9
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dvddarias/rdocker/commit/949377de0154ade2d28c6d4c4ec33b65ea813b5a was made at 2018-04-25
---
 pkgs/by-name/rd/rdocker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rd/rdocker/package.nix b/pkgs/by-name/rd/rdocker/package.nix
index 3dacf276700e..5a7c769a943c 100644
--- a/pkgs/by-name/rd/rdocker/package.nix
+++ b/pkgs/by-name/rd/rdocker/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "rdocker";
-  version = "0-unstable-2018-07-17";
+  version = "0-unstable-2018-04-25";
 
   src = fetchFromGitHub {
     owner = "dvddarias";
