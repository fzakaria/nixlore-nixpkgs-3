From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohpprinter: 3.9.1 -> 3.11.1
Date: Wed, 23 Dec 2026 17:25:07 +0000
Message-ID: <606547.patch.f6eac96a6321@nixpkgs.nixlore.dev>
In-Reply-To: <606547@nixpkgs.nixlore.dev>
References: <606547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606547/commits/f6eac96a6321774200048edbed4497699fef0e02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohpprinter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohpprinter/default.nix b/pkgs/development/python-modules/aiohpprinter/default.nix
index e6a33e61c227..36d69d27eda6 100644
--- a/pkgs/development/python-modules/aiohpprinter/default.nix
+++ b/pkgs/development/python-modules/aiohpprinter/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohpprinter";
-  version = "3.9.1";
+  version = "3.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "chemelli74";
     repo = "aiohpprinter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T3zUf23BdfBfE4MnA/u+lX/Q3kLxdUHrKaoGcV5KJCY=";
+    hash = "sha256-oppV/NIftvo0f9y/Rj8s4NN0ViN+vqIAk6wxcdr7oNA=";
   };
 
   postPatch = ''
