From: "Ricardo Steijn" <ricardo.steijn97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] labwc: 0.20.2 -> 0.20.4
Date: Thu, 31 Dec 2026 01:49:08 +0000
Message-ID: <609677.patch.baa444016420@nixpkgs.nixlore.dev>
In-Reply-To: <609677@nixpkgs.nixlore.dev>
References: <609677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609677/commits/baa444016420559e14466e24897da1e3b21f8d02
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/labwc/labwc/blob/0.20.4/NEWS.md
---
 pkgs/by-name/la/labwc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
index aba9e2e6b50c..7e1a05ee7620 100644
--- a/pkgs/by-name/la/labwc/package.nix
+++ b/pkgs/by-name/la/labwc/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc";
-  version = "0.20.2";
+  version = "0.20.4";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc";
     tag = finalAttrs.version;
-    hash = "sha256-gKix9UW4np6fMoMZgHN9G4opwbPkT6ax5G5ZWQCzYio=";
+    hash = "sha256-tLvWkKRgCnZkfJMpRouTjsVyoUt2EY7i7YkUdxnDWyw=";
   };
 
   postPatch = ''
