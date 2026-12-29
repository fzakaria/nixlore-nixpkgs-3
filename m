From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-mail: 1.6.8 -> 1.6.9
Date: Tue, 29 Dec 2026 21:42:07 +0000
Message-ID: <609140.patch.d1ef6462a6c5@nixpkgs.nixlore.dev>
In-Reply-To: <609140@nixpkgs.nixlore.dev>
References: <609140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609140/commits/d1ef6462a6c5ccd3214edacb6ad5c715df86b3a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sabuhish/fastapi-mail/compare/v1.6.8...v1.6.9

Changelog: https://github.com/sabuhish/fastapi-mail/releases/tag/v1.6.9
---
 pkgs/development/python-modules/fastapi-mail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index 837a2be8723c..4b978863a5f7 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-mail";
-  version = "1.6.8";
+  version = "1.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sabuhish";
     repo = "fastapi-mail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KWwR/p3CFjQCLPa+TRFVLwVn+y5pqs7ZjRnce2f5B0U=";
+    hash = "sha256-vCcuFgp5EBUH7PfGkMd8Ay0teseaLdV2T0FNw09V0cY=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
