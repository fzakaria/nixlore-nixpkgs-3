From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepl: 1.33.0 -> 2.2.0
Date: Wed, 25 Nov 2026 12:09:07 +0000
Message-ID: <593024.patch.f0219be44805@nixpkgs.nixlore.dev>
In-Reply-To: <593024@nixpkgs.nixlore.dev>
References: <593024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593024/commits/f0219be448056e54fdd186825a09bc4e18f54b66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
index f9a6534a9768..f6ee1a6f12fd 100644
--- a/pkgs/development/python-modules/deepl/default.nix
+++ b/pkgs/development/python-modules/deepl/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "deepl";
-  version = "1.33.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-3ewzD8e2F0BhMf7YETf9O7Q9G64D7L1IyLjpy1hR4wM=";
+    hash = "sha256-C/h8AvGk5YAt2yYpGs4x7tvpPC8q83ALRCkEHa5B0Uc=";
   };
 
   build-system = [ poetry-core ];
