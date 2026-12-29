From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-cs20151215: 7.5.0 -> 7.6.0
Date: Tue, 29 Dec 2026 22:07:04 +0000
Message-ID: <609158.patch.9b139caf6cd6@nixpkgs.nixlore.dev>
In-Reply-To: <609158@nixpkgs.nixlore.dev>
References: <609158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609158/commits/9b139caf6cd6ce5e51b141b1adacd455f5326e26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index e6e7e24e4350..7d268dc9846e 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.5.0";
+  version = "7.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-BjOcXoEExszITrkHPXf5ismWxY9vyuFAkFDxSXxnyo0=";
+    hash = "sha256-e/Vz9lK8DaF40BbM0jQnuERZHV/iwR4DKhl5RJXablM=";
   };
 
   build-system = [ setuptools ];
