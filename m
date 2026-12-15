From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gersemi: 0.29.2 -> 0.30.0
Date: Tue, 15 Dec 2026 00:03:58 +0000
Message-ID: <602574.patch.c2b5595e9f9e@nixpkgs.nixlore.dev>
In-Reply-To: <602574@nixpkgs.nixlore.dev>
References: <602574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602574/commits/c2b5595e9f9ea75a311fc6d8573706dd19340f17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215000358.B7_XSyg5iB7fH5ZONYmzCVUVxy1dWumAzgeCaPBvr2c@z>

---
 pkgs/by-name/ge/gersemi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gersemi/package.nix b/pkgs/by-name/ge/gersemi/package.nix
index 0a37a55c3c99..7ded99990231 100644
--- a/pkgs/by-name/ge/gersemi/package.nix
+++ b/pkgs/by-name/ge/gersemi/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gersemi";
-  version = "0.29.2";
+  version = "0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlankSpruce";
     repo = "gersemi";
     tag = finalAttrs.version;
-    hash = "sha256-PEx5cT6jn0v4fm5ABqBvUKaJH9YS8kfZWdg5rUHSrUw=";
+    hash = "sha256-TX+30pkF/Z7o0PWpCWq+GfFp9mHmJxP+n1rbIylGPKQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
