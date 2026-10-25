From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.domdf-python-tools: 3.10.0 -> 3.11.1
Date: Sun, 25 Oct 2026 17:06:45 +0000
Message-ID: <578900.patch.5e2d45bd5a00@nixpkgs.nixlore.dev>
In-Reply-To: <578900@nixpkgs.nixlore.dev>
References: <578900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578900/commits/5e2d45bd5a00e312330687d52fffb91d7f82c0f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/domdf-python-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/domdf-python-tools/default.nix b/pkgs/development/python-modules/domdf-python-tools/default.nix
index 379447e35781..139ef00121a8 100644
--- a/pkgs/development/python-modules/domdf-python-tools/default.nix
+++ b/pkgs/development/python-modules/domdf-python-tools/default.nix
@@ -8,13 +8,13 @@
 }:
 buildPythonPackage rec {
   pname = "domdf-python-tools";
-  version = "3.10.0";
+  version = "3.11.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "domdf_python_tools";
-    hash = "sha256-KuMI0vTx6RRfX0ulf4QPv9HCmD7ibkgkNHeJZJ064pg=";
+    hash = "sha256-XAEfvYkcxv3EdEX9x86lagsL0sk79o2NDmMXvBVC5Sk=";
   };
 
   build-system = [ hatch-requirements-txt ];
