From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfastnoiselite-ledfx: 0.0.9 -> 0.1.0
Date: Sun, 27 Dec 2026 09:11:38 +0000
Message-ID: <607969.patch.4a29170faf51@nixpkgs.nixlore.dev>
In-Reply-To: <607969@nixpkgs.nixlore.dev>
References: <607969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607969/commits/4a29170faf51ff0a2af1ad0fbf195f98c0f91931
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfastnoiselite-ledfx/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix b/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix
index 23d39c81c91b..204c77e26e1c 100644
--- a/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix
+++ b/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfastnoiselite-ledfx";
-  version = "0.0.9";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     repo = "pyfastnoiselite-ledfx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-FbE1nlCrMVEJZkWvPUtuz0MnDkQHEwCN5NUS2aNj8ic=";
+    hash = "sha256-oomLdy63Y0MTebhAMgNwUJlnE2Cu/mJ7zZ9gWmnnFhw=";
   };
 
   build-system = [
