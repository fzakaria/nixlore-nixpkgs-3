From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kagglehub: 1.0.3 -> 1.0.4
Date: Wed, 30 Dec 2026 02:50:38 +0000
Message-ID: <609250.patch.8aabb6098833@nixpkgs.nixlore.dev>
In-Reply-To: <609250@nixpkgs.nixlore.dev>
References: <609250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609250/commits/8aabb609883307138e31d6ad94ca7fcc6b21bf6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kagglehub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kagglehub/default.nix b/pkgs/development/python-modules/kagglehub/default.nix
index 78c8a4f0ed67..c58b6b616b4f 100644
--- a/pkgs/development/python-modules/kagglehub/default.nix
+++ b/pkgs/development/python-modules/kagglehub/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kagglehub";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kagglehub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rBMenXfg4eL8nXZek1TerhnOkU/sauoqahW6BBg3IUA=";
+    hash = "sha256-2GKlgOQbuHCvIQhBAgYFVsW/F+QJYHU5yAgsgfUl/q4=";
   };
 
   build-system = [
