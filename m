From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xtensor-blas: 0.23.0 -> 0.24.0
Date: Wed, 30 Dec 2026 18:08:48 +0000
Message-ID: <609519.patch.78927e2a6b2b@nixpkgs.nixlore.dev>
In-Reply-To: <609519@nixpkgs.nixlore.dev>
References: <609519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609519/commits/78927e2a6b2b89a4067754786e6e801f58bd0ef3
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtensor-blas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
index 68f8dcf0cd0a..18c794f8dbbe 100644
--- a/pkgs/by-name/xt/xtensor-blas/package.nix
+++ b/pkgs/by-name/xt/xtensor-blas/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtensor-blas";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xtensor-blas";
     tag = finalAttrs.version;
-    hash = "sha256-3g84TMOBWq9q8O6GipwdsugjGhPwkZE1cXbRsnVp3Ls=";
+    hash = "sha256-ayXZR97AqTPZVIrWNtxV5fUBNzieU586WCCVyW2S2Xg=";
   };
 
   # test case THREW exception: Could not find workspace size for gelsd
