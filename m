From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.functions-framework: 3.10.2 -> 3.10.3
Date: Mon, 14 Dec 2026 15:23:57 +0000
Message-ID: <602362.patch.8f26298f454a@nixpkgs.nixlore.dev>
In-Reply-To: <602362@nixpkgs.nixlore.dev>
References: <602362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602362/commits/8f26298f454af2c650f6e3ed7c1605e31a864f7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/functions-framework/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/functions-framework/default.nix b/pkgs/development/python-modules/functions-framework/default.nix
index 57ebbfffc618..22fbc06d27d9 100644
--- a/pkgs/development/python-modules/functions-framework/default.nix
+++ b/pkgs/development/python-modules/functions-framework/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "functions-framework";
-  version = "3.10.2";
+  version = "3.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "functions-framework-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JiDerfEXlamZWzHxZaTJN/QFMXSph5YDtRsZM4hb4hs=";
+    hash = "sha256-hUD+SxavG2KG+HFaLX7FlbiR2yJzk8di8zscekTRyTM=";
   };
 
   build-system = [ setuptools ];
