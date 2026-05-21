From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] julefmt: fix version date
Date: Thu, 21 May 2026 14:28:52 +0000
Message-ID: <522675.patch.af927990a6e1@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/af927990a6e1bf3f3ac9d4bb292c6eba395c4dce
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/julelang/julefmt/commit/7ac9b383013d13a03bc06f90f0b86f4fca11a4a8 was made at 2026-06-05
---
 pkgs/by-name/ju/julefmt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/julefmt/package.nix b/pkgs/by-name/ju/julefmt/package.nix
index ef69c37c026c..4936e12ee405 100644
--- a/pkgs/by-name/ju/julefmt/package.nix
+++ b/pkgs/by-name/ju/julefmt/package.nix
@@ -7,7 +7,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "julefmt";
-  version = "0.0.0-unstable-2026-05-02";
+  version = "0.0.0-unstable-2026-06-05";
 
   src = fetchFromGitHub {
     owner = "julelang";
