From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.58.0 -> 2.61.3
Date: Thu, 31 Dec 2026 13:29:37 +0000
Message-ID: <609831.patch.7d0cbe9a5592@nixpkgs.nixlore.dev>
In-Reply-To: <609831@nixpkgs.nixlore.dev>
References: <609831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609831/commits/7d0cbe9a559231371b2bf91ce2882f58eea51ba0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resend/resend-python/compare/v2.58.0...v2.61.3

Changelog: https://github.com/resend/resend-python/releases/tag/v2.61.3
---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index fae3c84d39ca..bebb7d94f1a5 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.58.0";
+  version = "2.61.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EKsxr/nfWYSZNRHLdb0Vb04GmJX6V9U5VRGbvEhM/oA=";
+    hash = "sha256-Zofm5Gb7PijssUUFNKzwv2/4GyyjeZUF9Yoo07VL1LY=";
   };
 
   build-system = [ setuptools ];
