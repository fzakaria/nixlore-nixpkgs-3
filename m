From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comet-ml: 3.59.0 -> 3.59.1
Date: Fri, 18 Dec 2026 11:13:13 +0000
Message-ID: <604162.patch.202241729baf@nixpkgs.nixlore.dev>
In-Reply-To: <604162@nixpkgs.nixlore.dev>
References: <604162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604162/commits/202241729baf5df7d9eb04f6bf665cc1dc4e3ef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comet-ml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
index aecf7ddf7491..f3c25e49cf8e 100644
--- a/pkgs/development/python-modules/comet-ml/default.nix
+++ b/pkgs/development/python-modules/comet-ml/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "comet-ml";
-  version = "3.59.0";
+  version = "3.59.1";
   pyproject = true;
 
   # No GitHub repository
   src = fetchPypi {
     pname = "comet_ml";
     inherit (finalAttrs) version;
-    hash = "sha256-8CtDrUFXXVOPgypGKyP8BzA6A6PjG7tDONclvXHOK0o=";
+    hash = "sha256-o6kVFo6j9ymmsOBbMX1syi02V6jmsnrw5h6nPnrbEDc=";
   };
 
   build-system = [
