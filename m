From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-bugbear: 26.11.22 -> 26.12.12
Date: Mon, 14 Dec 2026 08:45:46 +0000
Message-ID: <602240.patch.6871fa1b9eee@nixpkgs.nixlore.dev>
In-Reply-To: <602240@nixpkgs.nixlore.dev>
References: <602240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602240/commits/6871fa1b9eeeb0690f407e5c84591c6a15367c65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-bugbear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index 094cd1a305cd..073cac29d087 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
-  version = "26.11.22";
+  version = "26.12.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8-bugbear";
     tag = version;
-    hash = "sha256-PdpgX/RHySM2Dwk4qMxl7OW6SN8P7Ak/V0c9MOZAmUk=";
+    hash = "sha256-nLPqYSWe/QmLHV9or40sMAZLuwDVuCA+kQPqwatCWGE=";
   };
 
   build-system = [ setuptools ];
