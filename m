From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python: datadog: 0.10.0 -> 0.20.0
Date: Thu, 05 Apr 2018 18:59:59 +0000
Message-ID: <38483.patch.6956ddfe6814@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483/commits/6956ddfe6814f3948cd1293e5a7c921887af672f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datadog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index 20d6db20404a..7b07f343d21f 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "datadog";
-  version = "0.10.0";
+  version = "0.20.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0y2if4jj43n5jis20imragvhhyhr840w4m1g7j7fxh9bn7h273zp";
+    sha256 = "7bb4af836d7422a6138f983b81c16acd56c2d608913982602856cc273ae74768";
   };
 
   buildInputs = [ pillow tox mock six nose ];
