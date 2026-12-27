From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] oelint-adv: 9.16.0 -> 9.16.1
Date: Sun, 27 Dec 2026 09:12:13 +0000
Message-ID: <607970.patch.e7dccb25eb3b@nixpkgs.nixlore.dev>
In-Reply-To: <607970@nixpkgs.nixlore.dev>
References: <607970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607970/commits/e7dccb25eb3b84e293c367c812cbbbcef45b3d4f
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.16.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index 83de10ce8b28..5f8b0d8f35cb 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.16.0";
+  version = "9.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-xiw2fTmF+dGm4oSAYrc9tfx4ynff7W+b1KFYSIJsMHE=";
+    hash = "sha256-qOtUjUbn8WSOzRR7PMA6pLlJ5/GGxK8/7C7+Bu/uNlU=";
   };
 
   postPatch = ''
