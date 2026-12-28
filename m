From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fatrop: 1.1.0 -> 1.2.0
Date: Mon, 28 Dec 2026 02:31:28 +0000
Message-ID: <608305.patch.b0ba080775a4@nixpkgs.nixlore.dev>
In-Reply-To: <608305@nixpkgs.nixlore.dev>
References: <608305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608305/commits/b0ba080775a447c5bee0b2de3d9a2669fdc14302
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meco-group/fatrop/compare/v1.1.0...v1.2.0
---
 pkgs/by-name/fa/fatrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index eaec8c8b422f..bdc2dae58589 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrop";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "meco-group";
     repo = "fatrop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WiIryO2bMtupJ2tvMY24Smrf86wgCNNxZbQJMn6ey/A=";
+    hash = "sha256-xSF+rbr8jeWdoPxgr0y6glwSHhquKlUk0T7Yd//0Ar0=";
   };
 
   nativeBuildInputs = [ cmake ];
