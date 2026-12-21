From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.declinate: 0.0.7 -> 0.0.8
Date: Mon, 21 Dec 2026 15:48:21 +0000
Message-ID: <605590.patch.cd2b4fb99bd7@nixpkgs.nixlore.dev>
In-Reply-To: <605590@nixpkgs.nixlore.dev>
References: <605590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605590/commits/cd2b4fb99bd78853d680f1538853826b5bb07529
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/declinate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/declinate/default.nix b/pkgs/development/python-modules/declinate/default.nix
index 4eb08120bacd..b0f8a9890e39 100644
--- a/pkgs/development/python-modules/declinate/default.nix
+++ b/pkgs/development/python-modules/declinate/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "declinate";
-  version = "0.0.7";
+  version = "0.0.8";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "declinate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GkIg9PcH3VexwFdHLLDiM3yQfV8ryyBMprBNUSAC2L0=";
+    hash = "sha256-QUGGso8ZZ+bl0fvLECgqHYsryAgBgCVoP/f56Eqem4c=";
   };
 
   build-system = [
