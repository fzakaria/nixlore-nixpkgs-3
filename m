From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] bsp-layout: fix version date
Date: Thu, 21 May 2026 14:28:50 +0000
Message-ID: <522675.patch.92c5650cf487@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/92c5650cf487e0c602043b2e5314de3dc98a4673
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/phenax/bsp-layout/commit/9d60fc271454ea1bfca598575207a06d8d172d3e was made at 2022-07-27
---
 pkgs/by-name/bs/bsp-layout/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bsp-layout/package.nix b/pkgs/by-name/bs/bsp-layout/package.nix
index a273fe92234b..283657f4145a 100644
--- a/pkgs/by-name/bs/bsp-layout/package.nix
+++ b/pkgs/by-name/bs/bsp-layout/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "bsp-layout";
-  version = "0.0.10-unstable-2022-06-19";
+  version = "0.0.10-unstable-2022-07-27";
 
   src = fetchFromGitHub {
     owner = "phenax";
