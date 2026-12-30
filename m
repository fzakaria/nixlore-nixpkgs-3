From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylatexenc: 2.11 -> 2.12
Date: Wed, 30 Dec 2026 05:01:41 +0000
Message-ID: <609283.patch.ef4f01710e11@nixpkgs.nixlore.dev>
In-Reply-To: <609283@nixpkgs.nixlore.dev>
References: <609283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609283/commits/ef4f01710e111540d2b031dc6cf0a9c313864c33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylatexenc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylatexenc/default.nix b/pkgs/development/python-modules/pylatexenc/default.nix
index 590305f874e5..0a4f89495059 100644
--- a/pkgs/development/python-modules/pylatexenc/default.nix
+++ b/pkgs/development/python-modules/pylatexenc/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylatexenc";
-  version = "2.11";
+  version = "2.12";
 
   pyproject = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "phfaist";
     repo = "pylatexenc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zv3Sjx0YpSCnoHHf3CSiGaFMS7FNgUUwvIxNX/k9tOg=";
+    hash = "sha256-mjnHga7v7UmB93uSSwQ+Oras2GKjff0VJfu2uFrLRU4=";
   };
 
   build-system = [ setuptools ];
