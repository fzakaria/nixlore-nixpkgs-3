From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.letpot: 0.7.2 -> 0.7.3
Date: Fri, 01 Jan 2027 08:16:17 +0000
Message-ID: <610080.patch.19e365a4f988@nixpkgs.nixlore.dev>
In-Reply-To: <610080@nixpkgs.nixlore.dev>
References: <610080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610080/commits/19e365a4f988b886ad111db72dd80d49feed4ff2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpelgrom/python-letpot/compare/v0.7.2...v0.7.3

Changelog: https://github.com/jpelgrom/python-letpot/releases/tag/v0.7.3
---
 pkgs/development/python-modules/letpot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/letpot/default.nix b/pkgs/development/python-modules/letpot/default.nix
index 031137a035d3..003f0f67d703 100644
--- a/pkgs/development/python-modules/letpot/default.nix
+++ b/pkgs/development/python-modules/letpot/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "letpot";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpelgrom";
     repo = "python-letpot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aHU97f61F3wkT6O4oJhMi5VajiSP2WO0hxrR8lgDRx8=";
+    hash = "sha256-9B0vAcTlsDfHiiz63AWocmgEyGsVhXn7hysESuzvluw=";
   };
 
   nativeBuildInputs = [
