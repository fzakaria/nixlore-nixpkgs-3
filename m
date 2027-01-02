From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.resend: 2.58.0 -> 2.61.3
Date: Sat, 02 Jan 2027 14:11:11 +0000
Message-ID: <610635.patch.7d0cbe9a5592@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/7d0cbe9a559231371b2bf91ce2882f58eea51ba0
X-GitHub-Login: imcvampire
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
