From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalplatform: 3.0.0 -> 3.1.0
Date: Wed, 30 Dec 2026 16:23:31 +0000
Message-ID: <609490.patch.f8039944c313@nixpkgs.nixlore.dev>
In-Reply-To: <609490@nixpkgs.nixlore.dev>
References: <609490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609490/commits/f8039944c313e0f707c4abb20a8cd596207b28ff
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kaoh/globalplatform/releases/tag/3.1.0
---
 pkgs/by-name/gl/globalplatform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
index b78a9e58c043..41964cbb853c 100644
--- a/pkgs/by-name/gl/globalplatform/package.nix
+++ b/pkgs/by-name/gl/globalplatform/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "globalplatform";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "kaoh";
     repo = "globalplatform";
     tag = finalAttrs.version;
-    sha256 = "sha256-ZnPu94q4wye9uH8A7N13Q5kt9M5sJjTEHpeveVUpLzc=";
+    sha256 = "sha256-bJ8evs5yI0Uh10HslJ2TDaJzOcRHIdD9F90aqeQTmXI=";
   };
 
   nativeBuildInputs = [
