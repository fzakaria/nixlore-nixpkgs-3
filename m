From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysequoia: 0.1.36 -> 0.1.37
Date: Sat, 19 Dec 2026 21:15:49 +0000
Message-ID: <604801.patch.6d8dc2ad8e5c@nixpkgs.nixlore.dev>
In-Reply-To: <604801@nixpkgs.nixlore.dev>
References: <604801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604801/commits/6d8dc2ad8e5c0462a171c8ec4f6d1fb80e49b6a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysequoia/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysequoia/default.nix b/pkgs/development/python-modules/pysequoia/default.nix
index c5e61f75af7b..d4d45e9f636c 100644
--- a/pkgs/development/python-modules/pysequoia/default.nix
+++ b/pkgs/development/python-modules/pysequoia/default.nix
@@ -8,17 +8,17 @@
 
 buildPythonPackage rec {
   pname = "pysequoia";
-  version = "0.1.36";
+  version = "0.1.37";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Pj+NHgA87Av3tDfWn2WcPUrnhKwosFlYDvh/tW6ACdk=";
+    hash = "sha256-3QPv7JqwsDX109iZ8C4VkVC97hcEnuAYVljFk+id7iw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-u6v48wj3kqV/15zbeePuvIpZBxcUg9DU6G1Zmz5SYUU=";
+    hash = "sha256-QVfA+jIu+3DnUtA0cZP6nGOFjFb7vbhHzZLcb1DGvo4=";
   };
 
   nativeBuildInputs = [
