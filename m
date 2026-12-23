From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apswutils: 0.1.2 -> 0.1.3
Date: Wed, 23 Dec 2026 18:55:46 +0000
Message-ID: <606576.patch.c4af64b76685@nixpkgs.nixlore.dev>
In-Reply-To: <606576@nixpkgs.nixlore.dev>
References: <606576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606576/commits/c4af64b76685c654e4d184ab3aeff80e63a1ef85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apswutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apswutils/default.nix b/pkgs/development/python-modules/apswutils/default.nix
index 707309af83a6..7207108ce902 100644
--- a/pkgs/development/python-modules/apswutils/default.nix
+++ b/pkgs/development/python-modules/apswutils/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apswutils";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "apswutils";
     tag = finalAttrs.version;
-    hash = "sha256-lqtgjQ4nhmcf52mFeXdFxvd8WNsDDR9PEeWAncBX46g=";
+    hash = "sha256-/2sIE3P9tdxir08nGIWcb5J2usvfcifzkOavwkg51KY=";
   };
 
   build-system = [
