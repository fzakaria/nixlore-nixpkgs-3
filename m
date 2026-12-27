From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-webencodings: 0.6.0.20261104 -> 0.6.0.20261223
Date: Sun, 27 Dec 2026 01:43:50 +0000
Message-ID: <607846.patch.55c62959c86f@nixpkgs.nixlore.dev>
In-Reply-To: <607846@nixpkgs.nixlore.dev>
References: <607846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607846/commits/55c62959c86fd968876f7c768599f0a7bd8bdde2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/types-webencodings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
index 26dd125f5d6c..9086e7d1a3fe 100644
--- a/pkgs/development/python-modules/types-webencodings/default.nix
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-webencodings";
-  version = "0.6.0.20261104";
+  version = "0.6.0.20261223";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_webencodings";
     inherit (finalAttrs) version;
-    hash = "sha256-MCHX6nARpKUaQ7LcTA5IVsjZsbsaGj0lAKsXciQiWwg=";
+    hash = "sha256-rfGdIumzftztq38komPi81oJDpeOk5sjohjQvWKnuhM=";
   };
 
   build-system = [ setuptools ];
