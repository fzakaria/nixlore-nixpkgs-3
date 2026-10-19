From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.texttable: 1.7.0 -> 1.7.5
Date: Mon, 19 Oct 2026 22:18:08 +0000
Message-ID: <576140.patch.3958db0e98d2@nixpkgs.nixlore.dev>
In-Reply-To: <576140@nixpkgs.nixlore.dev>
References: <576140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576140/commits/3958db0e98d27af4a53698b37179931024811632
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/texttable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/texttable/default.nix b/pkgs/development/python-modules/texttable/default.nix
index 803bcf9288bb..4f1d9fc97a0c 100644
--- a/pkgs/development/python-modules/texttable/default.nix
+++ b/pkgs/development/python-modules/texttable/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "texttable";
-  version = "1.7.0";
+  version = "1.7.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LSBo+1URWAfTrHekymj6SIA+hOuw7iNA+FgQejZSJjg=";
+    hash = "sha256-5vAsCzKRK4U39kp+Es9JzWwyuYdR6VL0n4QiYNB5Ltk=";
   };
 
   build-system = [ setuptools ];
