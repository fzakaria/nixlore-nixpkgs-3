From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yfinance: 1.8.0 -> 1.9.0
Date: Sun, 27 Dec 2026 13:41:41 +0000
Message-ID: <608051.patch.4eb7f56e2ced@nixpkgs.nixlore.dev>
In-Reply-To: <608051@nixpkgs.nixlore.dev>
References: <608051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608051/commits/4eb7f56e2ced3909cdd5bbf9edb35d6414a88253
X-GitHub-Login: r-ryantm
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
