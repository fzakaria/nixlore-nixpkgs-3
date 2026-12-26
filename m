From: "Fridella Nythell" <git@frdl.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-footnote: pin to flit-core_3
Date: Sat, 26 Dec 2026 12:41:16 +0000
Message-ID: <607625.patch.a86ebbbfd11f@nixpkgs.nixlore.dev>
In-Reply-To: <607625@nixpkgs.nixlore.dev>
References: <607625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607625/commits/a86ebbbfd11f1bdf5555bec173f8181dd54dc603
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdformat-footnote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-footnote/default.nix b/pkgs/development/python-modules/mdformat-footnote/default.nix
index e6151ef2e221..6ea4b33ea4fe 100644
--- a/pkgs/development/python-modules/mdformat-footnote/default.nix
+++ b/pkgs/development/python-modules/mdformat-footnote/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   mdformat,
   mdit-py-plugins,
 }:
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-KPxPDKG3aC5zLdrJRL3kzFMpLJ0Yk5UZXW4CamC1/NQ=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     mdformat
