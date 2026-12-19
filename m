From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-tabulate: 0.10.0.20261206 -> 0.10.0.20261217
Date: Sat, 19 Dec 2026 15:03:54 +0000
Message-ID: <604694.patch.13866c117330@nixpkgs.nixlore.dev>
In-Reply-To: <604694@nixpkgs.nixlore.dev>
References: <604694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604694/commits/13866c117330414e4c98e14b7d0a86c8254b8809
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219150354.1oXsm23o6X6SMXW9k1hoRywJ5ejATz5Fem8zO9euQgc@z>

---
 pkgs/development/python-modules/types-tabulate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index cee060715662..3e8395a2e728 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-tabulate";
-  version = "0.10.0.20261206";
+  version = "0.10.0.20261217";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tabulate";
     inherit version;
-    hash = "sha256-Xc0czwcmyRqRVL7hA5emzBsrGhdkQAm9ZoIxJpo+5qE=";
+    hash = "sha256-aW1qWwWfsKIgNYVWhHt6Rgv8cJYmUteBePIuLLdRsws=";
   };
 
   build-system = [ setuptools ];
