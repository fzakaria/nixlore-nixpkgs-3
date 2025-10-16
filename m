From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shap: 0.52.0 -> 0.55.0
Date: Thu, 16 Oct 2025 17:45:27 +0000
Message-ID: <452662.patch.ec945350fcac@nixpkgs.nixlore.dev>
In-Reply-To: <452662@nixpkgs.nixlore.dev>
References: <452662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452662/commits/ec945350fcacdc6417c91a535121055d8f19827a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index 2a2f21341537..910454f3dba4 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -40,14 +40,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shap";
-  version = "0.52.0";
+  version = "0.55.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "shap";
     repo = "shap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/U/FdJlsLcu4m1X4R5rr4S7Q79L57Q6MKIVQppW/LR0=";
+    hash = "sha256-5o0OGP+ANXvCFiR5zDJ/aTuaXrTBxPok8PdLkciu2Co=";
   };
 
   build-system = [
