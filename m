From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/49] python3Packages.lnkparse3: 1.6.0 -> 1.7.0
Date: Mon, 21 Dec 2026 09:32:21 +0000
Message-ID: <605404.patch.a526d3601310@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/a526d36013103e09997600fe076832228ee1af57
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Matmaus/LnkParse3/compare/v1.6.0...v1.7.0

Changelog: https://github.com/Matmaus/LnkParse3/blob/v1.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/lnkparse3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lnkparse3/default.nix b/pkgs/development/python-modules/lnkparse3/default.nix
index fb3563b96706..c15c41578ff9 100644
--- a/pkgs/development/python-modules/lnkparse3/default.nix
+++ b/pkgs/development/python-modules/lnkparse3/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "lnkparse3";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matmaus";
     repo = "LnkParse3";
     tag = "v${version}";
-    hash = "sha256-nTU6FMHM0hRwHBgszixZLArbhKKJmtwUXZC8ZW1KOvk=";
+    hash = "sha256-+2EUJg2HKypD2v4YQAICp/5/L5fMOIRYQzcingP2ve4=";
   };
 
   build-system = [ setuptools ];
