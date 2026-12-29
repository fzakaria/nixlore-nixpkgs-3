From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-spy: 0.8.1 -> 0.8.2
Date: Tue, 29 Dec 2026 08:54:55 +0000
Message-ID: <608847.patch.db1c3508ad95@nixpkgs.nixlore.dev>
In-Reply-To: <608847@nixpkgs.nixlore.dev>
References: <608847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608847/commits/db1c3508ad95906eb8d26c61d09c9dbcbc976f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shopify-spy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
index 7874034b5272..806bd71545ff 100644
--- a/pkgs/development/python-modules/shopify-spy/default.nix
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shopify-spy";
-  version = "0.8.1";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndgigliotti";
     repo = "shopify-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y7gyV46q/Ft7TXAfam0Xrx8WOeUGwG6jHkxiDSGuEEI=";
+    hash = "sha256-7di2rbhaAaD6MyaAdhHjRY15olsSvvdtKmjjBkfMCCM=";
   };
 
   build-system = [ hatchling ];
