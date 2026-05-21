From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python314Packages.contexttimer: fix version date
Date: Thu, 21 May 2026 14:28:54 +0000
Message-ID: <522675.patch.b1a8773e8180@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/b1a8773e81807ad823d8219c42eff88a1ec06adc
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/brouberol/contexttimer/commit/8e77927b8b75365f8e2bc456d2457b3e47c67815 was made at 2024-08-05
---
 pkgs/development/python-modules/contexttimer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
index 637d6426be15..88d2111d3789 100644
--- a/pkgs/development/python-modules/contexttimer/default.nix
+++ b/pkgs/development/python-modules/contexttimer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "contexttimer";
-  version = "0.3.3-unstable-2024-09-05";
+  version = "0.3.3-unstable-2024-08-05";
   pyproject = true;
 
   src = fetchFromGitHub {
