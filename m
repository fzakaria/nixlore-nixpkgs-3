From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.umap-learn: 0.6.0 -> 0.6.1
Date: Sat, 26 Dec 2026 04:23:46 +0000
Message-ID: <607510.patch.d297a5dc9624@nixpkgs.nixlore.dev>
In-Reply-To: <607510@nixpkgs.nixlore.dev>
References: <607510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607510/commits/d297a5dc9624f2e6c2b0b3fce02eb5fc24f00a7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/umap-learn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index 749c2649b5a6..3f0abb236438 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "umap-learn";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "umap";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-aHAMXVCx6cqg9z43KHnAeAXMoVWMTv7uyScxDGVKois=";
+    hash = "sha256-PbVYldbarMI+FkyBhHDa+hZ/n2y2RAgz3MHSk9p8D3g=";
   };
 
   build-system = [ setuptools ];
