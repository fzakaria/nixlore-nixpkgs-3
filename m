From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adafruit-platformdetect: 3.91.0 -> 3.92.0
Date: Thu, 31 Dec 2026 14:58:46 +0000
Message-ID: <609853.patch.75f5e667a712@nixpkgs.nixlore.dev>
In-Reply-To: <609853@nixpkgs.nixlore.dev>
References: <609853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609853/commits/75f5e667a712011360d3c50f5e40cfe88ca65b15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/adafruit/Adafruit_Python_PlatformDetect/releases/tag/3.92.0
---
 .../python-modules/adafruit-platformdetect/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-platformdetect/default.nix b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
index 37e647de92f5..de6e3dfad1a7 100644
--- a/pkgs/development/python-modules/adafruit-platformdetect/default.nix
+++ b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adafruit-platformdetect";
-  version = "3.91.0";
+  version = "3.92.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "adafruit_platformdetect";
     inherit (finalAttrs) version;
-    hash = "sha256-ycOmVj0cxkwzwqT7JksQyHUqgHPGUdVG19rtDqBA3+U=";
+    hash = "sha256-+keu4OzdQmW48207vAbBNfOdg9OW/GdWU3rbzTEdmpQ=";
   };
 
   build-system = [ setuptools-scm ];
