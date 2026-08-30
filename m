From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stripe: 15.5.1 -> 17.2.0
Date: Sun, 30 Aug 2026 14:33:06 +0000
Message-ID: <558060.patch.641892e98fe6@nixpkgs.nixlore.dev>
In-Reply-To: <558060@nixpkgs.nixlore.dev>
References: <558060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558060/commits/641892e98fe6f9c1b1388476e03bdf54b9fdf9e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stripe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stripe/default.nix b/pkgs/development/python-modules/stripe/default.nix
index 4a9323d4b474..bcf0a748a1cd 100644
--- a/pkgs/development/python-modules/stripe/default.nix
+++ b/pkgs/development/python-modules/stripe/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "stripe";
-  version = "15.5.1";
+  version = "17.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7oe2lkGfTWWgY3wxWDk96KIgHegbWJYyQYUXcT5OyO0=";
+    hash = "sha256-b/GODd/9764vhRcf7gwmXA1XLvrTxkYr08iv2lbvwf8=";
   };
 
   build-system = [ flit-core ];
