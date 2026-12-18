From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/92] python3Packages.aioquic: 1.7.2 -> 1.9.3
Date: Fri, 18 Dec 2026 20:44:10 +0000
Message-ID: <604396.patch.e5df9f57d8ee@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/e5df9f57d8ee55e8464839dff0e2a5c26d774a45
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218204410.J3qFWVsOmExuT2kclaskWqe82DjNw-e_hsP2gjxBrXU@z>

Changelog: https://github.com/aiortc/aioquic/blob/1.9.3/docs/changelog.rst
(cherry picked from commit cc3fde05447ffce6116294828d68614ae3ffd37f)
---
 pkgs/development/python-modules/aioquic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index d54954d777d9..43ada44e4da6 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioquic";
-  version = "1.7.2";
+  version = "1.9.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Te98sKaS3BLJlcw5epP0G3jMMLe/B4dpw6O7G6nc82I=";
+    hash = "sha256-+/Urv/hNew/ml/tFJvaGoHg6r/4n4Ozwfr45f3L0TTY=";
   };
 
   build-system = [ setuptools ];
