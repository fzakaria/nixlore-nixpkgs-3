From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-pytz: 2026.6.0.20261217 -> 2026.6.0.20261223
Date: Sat, 02 Jan 2027 13:19:28 +0000
Message-ID: <610549.patch.e9d0a39fd69d@nixpkgs.nixlore.dev>
In-Reply-To: <610549@nixpkgs.nixlore.dev>
References: <610549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610549/commits/e9d0a39fd69d301986ff198582ac5f94edf841ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index 51a4f6376866..00c573a0111d 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-pytz";
-  version = "2026.6.0.20261217";
+  version = "2026.6.0.20261223";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-Ca4vOUjMZfbVIYR0Qd9FXk6qqj/LVrfH6FilPxnDAvE=";
+    hash = "sha256-Y8auPrUjH9rVhkwkGmL9eSXJ2Z/a9E2VoKeCDv5BNCU=";
   };
 
   build-system = [ setuptools ];
