From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strawberry-graphql: 0.341.2 -> 0.350.0
Date: Sun, 27 Dec 2026 05:37:29 +0000
Message-ID: <607929.patch.492914ba18a8@nixpkgs.nixlore.dev>
In-Reply-To: <607929@nixpkgs.nixlore.dev>
References: <607929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607929/commits/492914ba18a84d13a19e23b648fd168051daf078
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/strawberry-graphql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index a85aa29210ed..e5d32460280b 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "strawberry-graphql";
-  version = "0.341.2";
+  version = "0.350.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry";
     tag = finalAttrs.version;
-    hash = "sha256-t6c9/dGCX2K7uybrHsIaRVP06KXeKHeMtrGNO+9uovA=";
+    hash = "sha256-qeB+7fxagBUIvUR341C8Nl2oPp/Q0IVSSnpU8PAwZXU=";
   };
 
   postPatch = ''
