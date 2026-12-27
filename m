From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parsedatetime: 2.6 -> 2.8
Date: Sun, 27 Dec 2026 04:29:04 +0000
Message-ID: <607907.patch.c7c269aeb8f2@nixpkgs.nixlore.dev>
In-Reply-To: <607907@nixpkgs.nixlore.dev>
References: <607907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607907/commits/c7c269aeb8f24891a59abee1e53c55af802d5799
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedatetime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedatetime/default.nix b/pkgs/development/python-modules/parsedatetime/default.nix
index ec04a946e276..2b3221fa57a1 100644
--- a/pkgs/development/python-modules/parsedatetime/default.nix
+++ b/pkgs/development/python-modules/parsedatetime/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "parsedatetime";
-  version = "2.6";
+  version = "2.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TLNo+7GKC3Ix9NdhGRZUUcjS41lRRV3+6XxiqHsE1FU=";
+    hash = "sha256-ykvPG5x7eBud5vqW/W/W9hApvxnqS74Zibn8kKADt34=";
   };
 
   build-system = [ setuptools ];
