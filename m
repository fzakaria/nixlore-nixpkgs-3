From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rare: 1.12.0.237 -> 1.12.0.247
Date: Mon, 28 Dec 2026 14:06:13 +0000
Message-ID: <608504.patch.1b38ac527cff@nixpkgs.nixlore.dev>
In-Reply-To: <608504@nixpkgs.nixlore.dev>
References: <608504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608504/commits/1b38ac527cffbc4e0f72187c5506dc9f3eafd5a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4e7207a3aa0202ebd9dea512b28fc2c4619e48e)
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
