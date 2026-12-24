From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trimesh: 5.2.2 -> 5.2.6
Date: Thu, 24 Dec 2026 16:05:53 +0000
Message-ID: <606963.patch.753d1ec23c7e@nixpkgs.nixlore.dev>
In-Reply-To: <606963@nixpkgs.nixlore.dev>
References: <606963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606963/commits/753d1ec23c7ee515d5e9491d31ec7388853bfa2a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikedh/trimesh/releases/tag/5.2.6
---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 95111e945a87..bd46eff82c6b 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trimesh";
-  version = "5.2.2";
+  version = "5.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikedh";
     repo = "trimesh";
     tag = finalAttrs.version;
-    hash = "sha256-MCoxY2TXK1XLceLZmKNxFhwmlrWC8yfQuRzT9hnFABE=";
+    hash = "sha256-eqeEBnyT/lLD1yC2mO9dzbpieHtlX4L6mSE46HOEZXA=";
   };
 
   build-system = [ setuptools ];
