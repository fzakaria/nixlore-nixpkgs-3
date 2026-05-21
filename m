From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] juledoc: fix version date
Date: Thu, 21 May 2026 14:28:42 +0000
Message-ID: <522675.patch.6402cf69e4a6@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/6402cf69e4a699eac973bafa3f2a148374f6032e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/julelang/juledoc/commit/8504254a30d04a403c1b3ac788b62491233421e5 was made at 2026-06-05
---
 pkgs/by-name/ju/juledoc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/juledoc/package.nix b/pkgs/by-name/ju/juledoc/package.nix
index b7e4abfc941e..b846be833afe 100644
--- a/pkgs/by-name/ju/juledoc/package.nix
+++ b/pkgs/by-name/ju/juledoc/package.nix
@@ -7,7 +7,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "juledoc";
-  version = "0.0.0-unstable-2026-04-13";
+  version = "0.0.0-unstable-2026-06-05";
 
   src = fetchFromGitHub {
     owner = "julelang";
