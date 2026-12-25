From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprobables: 0.7.1 -> 0.7.2
Date: Fri, 25 Dec 2026 09:17:21 +0000
Message-ID: <607158.patch.4321cd87670e@nixpkgs.nixlore.dev>
In-Reply-To: <607158@nixpkgs.nixlore.dev>
References: <607158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607158/commits/4321cd87670e0878bf8b9446643210b9c2a294f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/barrust/pyprobables/compare/v0.7.1...v0.7.2

Changelog: https://github.com/barrust/pyprobables/blob/v0.7.2/CHANGELOG.md
---
 pkgs/development/python-modules/pyprobables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprobables/default.nix b/pkgs/development/python-modules/pyprobables/default.nix
index 2030a8ee53b7..1fa786ccc96d 100644
--- a/pkgs/development/python-modules/pyprobables/default.nix
+++ b/pkgs/development/python-modules/pyprobables/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyprobables";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "barrust";
     repo = "pyprobables";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-elpBkRkhbOFC2XyM4Pjya99scKqCm93kxivtXT946cU=";
+    hash = "sha256-4XLyP2MmB9lz/7CjOgFRigbpmDhbJjK/Pt1ShgTRPfI=";
   };
 
   build-system = [ setuptools ];
