From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/92] python3Packages.aioquic: 1.3.0 -> 1.7.2
Date: Fri, 18 Dec 2026 20:44:09 +0000
Message-ID: <604396.patch.140902574a6e@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/140902574a6ea7b1ffc3080506be469b387b7098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218204409.l8xyTV2rgHrASuweCuWAehZGmCt4E_d-INqadAOeifc@z>

https://github.com/aiortc/aioquic/blob/1.7.2/docs/changelog.rst

(cherry picked from commit 9c93748f208e9ae8d5a3192b2ab5f757fa7d02d3)
---
 pkgs/development/python-modules/aioquic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index ce7d3959d24c..d54954d777d9 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioquic";
-  version = "1.3.0";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KNBwshg+PnmvqdTnvVWJYNDVOuuYvAzwo1iyebp5fJI=";
+    hash = "sha256-Te98sKaS3BLJlcw5epP0G3jMMLe/B4dpw6O7G6nc82I=";
   };
 
   build-system = [ setuptools ];
