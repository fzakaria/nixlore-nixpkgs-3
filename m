From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bracex: 3.2.2 -> 3.4
Date: Mon, 06 Jul 2026 05:41:31 +0000
Message-ID: <538875.patch.4af6e65fcd54@nixpkgs.nixlore.dev>
In-Reply-To: <538875@nixpkgs.nixlore.dev>
References: <538875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538875/commits/4af6e65fcd5443bf7d9552d9935dde851e00a0ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bracex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bracex/default.nix b/pkgs/development/python-modules/bracex/default.nix
index 1f021d673a2c..614fa626f542 100644
--- a/pkgs/development/python-modules/bracex/default.nix
+++ b/pkgs/development/python-modules/bracex/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "bracex";
-  version = "3.2.2";
+  version = "3.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0Yl2Fgs7oBpX1cU6XIw6olBu+p4KOmJGclH4K49WP94=";
+    hash = "sha256-l7aYvWZpHaNU25uIhgcDdsp9QrEE3itSDGfSUe7/v/g=";
   };
 
   nativeBuildInputs = [ hatchling ];
