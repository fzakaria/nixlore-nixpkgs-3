From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qstylizer: 0.2.4 -> 0.3.0
Date: Fri, 01 Jan 2027 17:19:37 +0000
Message-ID: <610227.patch.ac9196257ded@nixpkgs.nixlore.dev>
In-Reply-To: <610227@nixpkgs.nixlore.dev>
References: <610227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610227/commits/ac9196257ded2ffedb9b1a270e07b8b6c044cbf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qstylizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qstylizer/default.nix b/pkgs/development/python-modules/qstylizer/default.nix
index 26e4012b189c..ac541a5db754 100644
--- a/pkgs/development/python-modules/qstylizer/default.nix
+++ b/pkgs/development/python-modules/qstylizer/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "qstylizer";
-  version = "0.2.4";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blambright";
     repo = "qstylizer";
     tag = version;
-    hash = "sha256-Is/kYkSX9fOX+pLv5g1ns2OxeLpSkaCfO2jPIbiuIxA=";
+    hash = "sha256-qKWJUF+pWBWu+Bdv5arwiA48dyAaM9uNiQRGzS1sJw0=";
   };
 
   env.PBR_VERSION = version;
