From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.electrum-aionostr: 0.1.0 -> 0.2.0
Date: Wed, 23 Dec 2026 11:36:41 +0000
Message-ID: <606372.patch.360a74cf4602@nixpkgs.nixlore.dev>
In-Reply-To: <606372@nixpkgs.nixlore.dev>
References: <606372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606372/commits/360a74cf4602c12a528ed95e14c86cf7f1ec6c68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/electrum-aionostr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/electrum-aionostr/default.nix b/pkgs/development/python-modules/electrum-aionostr/default.nix
index d39f95fcb5da..a88e94ac1f38 100644
--- a/pkgs/development/python-modules/electrum-aionostr/default.nix
+++ b/pkgs/development/python-modules/electrum-aionostr/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "electrum-aionostr";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
   build-system = [ setuptools ];
 
   src = fetchPypi {
     pname = "electrum_aionostr";
     inherit version;
-    hash = "sha256-N3T46DEjiCcuEIUahpyfTT1KVNjVZIUcNuLcQCl77IQ=";
+    hash = "sha256-K5jt/6GgScZXSzgyY7xxk+43U0uyNqlrHsYvp4KPIeA=";
   };
 
   dependencies = [
