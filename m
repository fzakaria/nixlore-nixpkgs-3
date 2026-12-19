From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trimesh: 5.2.2 -> 5.2.5
Date: Sat, 19 Dec 2026 17:12:54 +0000
Message-ID: <604731.patch.e9aeafb3b6cc@nixpkgs.nixlore.dev>
In-Reply-To: <604731@nixpkgs.nixlore.dev>
References: <604731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604731/commits/e9aeafb3b6cc2256f24b2ae7ae5499f6631194b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 95111e945a87..60c4a59773ac 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trimesh";
-  version = "5.2.2";
+  version = "5.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikedh";
     repo = "trimesh";
     tag = finalAttrs.version;
-    hash = "sha256-MCoxY2TXK1XLceLZmKNxFhwmlrWC8yfQuRzT9hnFABE=";
+    hash = "sha256-r5QbbySNtvuubylinUMHX0yyOHFFz7JL5Ybty3cEOcc=";
   };
 
   build-system = [ setuptools ];
