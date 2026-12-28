From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.yfinance: 1.8.0 -> 1.9.0
Date: Mon, 28 Dec 2026 00:55:18 +0000
Message-ID: <608285.patch.4eb7f56e2ced@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/4eb7f56e2ced3909cdd5bbf9edb35d6414a88253
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index 9605230c0e83..fa104711420e 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yfinance";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranaroussi";
     repo = "yfinance";
     tag = finalAttrs.version;
-    hash = "sha256-gLZqLRecRsteZI8F8yRTNzNXGzumtRegQtWv/r90hIE=";
+    hash = "sha256-xm4AyFtRW1c6dLTYNfzxY9Ad/6annN9rXiVf1wkI8vY=";
   };
 
   build-system = [ setuptools ];
