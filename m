From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.langsmith: 0.15.0 -> 0.18.0
Date: Sat, 19 Dec 2026 23:27:34 +0000
Message-ID: <604849.patch.91b503e37182@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849/commits/91b503e371822a8ca41ed6e21948274e8cfb032f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langsmith-python/compare/v0.15.0...v0.18.0

Changelog: https://github.com/langchain-ai/langsmith-python/releases/tag/v0.18.0
---
 pkgs/development/python-modules/langsmith/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 833905478bc7..29ddb94d86fd 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langsmith";
-  version = "0.15.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N5dv7flAHrXJea8rfYkXLz0NeOpdL1BvBzcDvB1Bq9c=";
+    hash = "sha256-ta7AE9R4owTIHjmDhFx0iGdx+0pPuFUCMFCEwvXvnh0=";
   };
 
   postPatch = ''
