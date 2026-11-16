From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elastic-transport_9: 9.2.1 -> 9.6.2
Date: Mon, 16 Nov 2026 01:29:40 +0000
Message-ID: <588839.patch.0a20f5ff8cb7@nixpkgs.nixlore.dev>
In-Reply-To: <588839@nixpkgs.nixlore.dev>
References: <588839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588839/commits/0a20f5ff8cb71f133233578ac378ceee7798d1c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elastic-transport/9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/9.nix b/pkgs/development/python-modules/elastic-transport/9.nix
index aac391b98cc6..4965d42a31be 100644
--- a/pkgs/development/python-modules/elastic-transport/9.nix
+++ b/pkgs/development/python-modules/elastic-transport/9.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elastic-transport";
-  version = "9.2.1";
+  version = "9.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "elastic-transport-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bbqLpVRgWAaK27Uy0ch1f1Y2T0C+zFjqyH7TsuIdQUs=";
+    hash = "sha256-SjOxLSyE+Yjxr2eCEBXYo6VFnpyhSHph09fJ7Czp99c=";
   };
 
   build-system = [ setuptools ];
