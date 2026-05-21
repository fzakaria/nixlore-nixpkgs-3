From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python314Packages.colormath: fix version date
Date: Thu, 21 May 2026 14:28:23 +0000
Message-ID: <522675.patch.2b58c1207107@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/2b58c1207107aafac6aa696e90e8652261bd9093
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gtaylor/python-colormath/commit/4a076831fd5136f685aa7143db81eba27b2cd19a was made at 2021-08-17
---
 pkgs/development/python-modules/colormath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
index b52b7ae1c2cd..2a56f471563a 100644
--- a/pkgs/development/python-modules/colormath/default.nix
+++ b/pkgs/development/python-modules/colormath/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   # Switch to unstable which fixes an deprecation issue with newer numpy
   # versions, should be included in versions > 3.0
   # https://github.com/gtaylor/python-colormath/issues/104
-  version = "3.0.0-unstable-2021-04-17";
+  version = "3.0.0-unstable-2021-08-17";
   pyproject = true;
 
   src = fetchFromGitHub {
