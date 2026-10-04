From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/88] rare: 1.12.0.237 -> 1.12.0.247
Date: Sun, 04 Oct 2026 18:44:59 +0000
Message-ID: <570239.patch.c4e7207a3aa0@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/c4e7207a3aa0202ebd9dea512b28fc2c4619e48e
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
index a95b0d0e3ce5..8a8e33f21ec2 100644
--- a/pkgs/by-name/ra/rare/package.nix
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rare";
-  version = "1.12.0.237";
+  version = "1.12.0.247";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RareDevs";
     repo = "Rare";
     tag = finalAttrs.version;
-    hash = "sha256-APca/YE3/tDZPxw+sV0CG2s8/zjCMgglBoHQm4YNxK8=";
+    hash = "sha256-rBysktoCJ2CIxTsi9Yn+pOMIn3IbGXNH4XcOG9R44ws=";
   };
 
   nativeBuildInputs = [
