From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.langgraph-checkpoint-sqlite: 3.1.3 -> 3.2.0
Date: Tue, 22 Dec 2026 23:11:24 +0000
Message-ID: <606194.patch.19e8aa8aeaf8@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/19e8aa8aeaf85c198ff27351841a7ee08662d9fa
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-checkpoint-sqlite/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
index 229ae5d58826..f586b8125b94 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-checkpoint-sqlite";
-  version = "3.1.3";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpointsqlite==${finalAttrs.version}";
-    hash = "sha256-1uozKhaukwUTU/7zxuez8tf9BA5zW3IEI+6+cVpc2M0=";
+    hash = "sha256-3ry1xDAnFppfYHCPhAI1H53j6BBdjywko5Ynvz/kZmQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/checkpoint-sqlite";
