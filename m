From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] oelint-adv: 9.16.0 -> 9.16.1
Date: Mon, 28 Dec 2026 10:59:56 +0000
Message-ID: <608416.patch.481078c95d02@nixpkgs.nixlore.dev>
In-Reply-To: <608416@nixpkgs.nixlore.dev>
References: <608416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608416/commits/481078c95d022a85fe538b3d29dfe44d521d731e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.16.1

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit e7dccb25eb3b84e293c367c812cbbbcef45b3d4f)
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
