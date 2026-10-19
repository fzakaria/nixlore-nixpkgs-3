From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.texttable: 1.7.0 -> 1.7.6
Date: Mon, 19 Oct 2026 22:18:08 +0000
Message-ID: <576140.patch.608be693bce7@nixpkgs.nixlore.dev>
In-Reply-To: <576140@nixpkgs.nixlore.dev>
References: <576140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576140/commits/608be693bce7cd32df7bb48d947fb18aacff316d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/texttable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/texttable/default.nix b/pkgs/development/python-modules/texttable/default.nix
index 803bcf9288bb..f75b7f2c36a0 100644
--- a/pkgs/development/python-modules/texttable/default.nix
+++ b/pkgs/development/python-modules/texttable/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "texttable";
-  version = "1.7.0";
+  version = "1.7.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LSBo+1URWAfTrHekymj6SIA+hOuw7iNA+FgQejZSJjg=";
+    hash = "sha256-oUuBVVzB0v1tH0F53ShT1XTRXcHMlqwDglAHTjMd0R4=";
   };
 
   build-system = [ setuptools ];
