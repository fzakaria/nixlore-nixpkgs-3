From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.57.1 -> 2.58.0
Date: Thu, 17 Dec 2026 07:37:17 +0000
Message-ID: <603553.patch.357984e63e38@nixpkgs.nixlore.dev>
In-Reply-To: <603553@nixpkgs.nixlore.dev>
References: <603553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603553/commits/357984e63e38da80f39bfbc6d9d50e05aff11243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resend/resend-python/compare/v2.57.1...v2.58.0

Changelog: https://github.com/resend/resend-python/releases/tag/v2.58.0
---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index d17932d58caa..fae3c84d39ca 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.57.1";
+  version = "2.58.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hg0sIaxCc8R0d7iFMhsAErVPYTseRuRSk+D7U3PBwaw=";
+    hash = "sha256-EKsxr/nfWYSZNRHLdb0Vb04GmJX6V9U5VRGbvEhM/oA=";
   };
 
   build-system = [ setuptools ];
