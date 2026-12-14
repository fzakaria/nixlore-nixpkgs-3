From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kneaddata: 0.12.1 -> 0.12.4
Date: Mon, 14 Dec 2026 23:34:53 +0000
Message-ID: <602564.patch.5b005ec3674e@nixpkgs.nixlore.dev>
In-Reply-To: <602564@nixpkgs.nixlore.dev>
References: <602564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602564/commits/5b005ec3674e12fcb9a27f2cd18f6fa26f2b2c95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kneaddata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kneaddata/default.nix b/pkgs/development/python-modules/kneaddata/default.nix
index 2106017bc72d..47b1957550f7 100644
--- a/pkgs/development/python-modules/kneaddata/default.nix
+++ b/pkgs/development/python-modules/kneaddata/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kneaddata";
-  version = "0.12.1";
+  version = "0.12.4";
   pyproject = true;
 
   dependencies = [ setuptools ];
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "biobakery";
     repo = "kneaddata";
     tag = finalAttrs.version;
-    hash = "sha256-biZ6lS0a81CBAAhTOb1Ol38/YagLqXA3AbMr2nBmSEw=";
+    hash = "sha256-x0i03CA+eiX2UNzc2bAKkzL05JybDncqTcGQe2IsFxs=";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
