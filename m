From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.fasttransform: 0.0.5 -> 0.0.6
Date: Thu, 26 Nov 2026 14:41:01 +0000
Message-ID: <593662.patch.381a87a43de0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/381a87a43de0bc91d960839802461fb48c6ef276
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144101.m-yunNylG-O-59G2OVmS-ra7u9K25EpO4vxmP3lC2PA@z>

---
 pkgs/development/python-modules/fasttransform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransform/default.nix b/pkgs/development/python-modules/fasttransform/default.nix
index c5ea515c7708..abbd84dc2531 100644
--- a/pkgs/development/python-modules/fasttransform/default.nix
+++ b/pkgs/development/python-modules/fasttransform/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransform";
-  version = "0.0.5";
+  version = "0.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fasttransform";
     tag = finalAttrs.version;
-    hash = "sha256-hGIbUzKW1HevBPUeh536nRoO2d48yPweurj4ozYxLr4=";
+    hash = "sha256-08DgFIBFRAwXSFiWeXmlDG8KeQ7xTqx9X++U8rlOvGs=";
   };
 
   build-system = [ setuptools ];
