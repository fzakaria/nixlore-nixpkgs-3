From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.58.0 -> 2.61.2
Date: Thu, 24 Dec 2026 10:52:59 +0000
Message-ID: <606853.patch.98c6e65e381b@nixpkgs.nixlore.dev>
In-Reply-To: <606853@nixpkgs.nixlore.dev>
References: <606853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606853/commits/98c6e65e381b03acdc7a87204f4337d74da19fc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index fae3c84d39ca..b6cfb4878541 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.58.0";
+  version = "2.61.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EKsxr/nfWYSZNRHLdb0Vb04GmJX6V9U5VRGbvEhM/oA=";
+    hash = "sha256-fgFpwkK7YoM66P1TlR2m2g3Wmge7eTR3P1UxYfVGNBk=";
   };
 
   build-system = [ setuptools ];
