From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] python3Packages.langgraph-checkpoint: 4.4.1 -> 4.4.2
Date: Tue, 22 Dec 2026 23:11:22 +0000
Message-ID: <606194.patch.09382bac6516@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/09382bac6516e4ffe927c3f14eb08f2b8b550737
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin SWE-2.1
---
 .../python-modules/langgraph-checkpoint/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
index 158a10a2a94f..493e365745c6 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-checkpoint";
-  version = "4.4.1";
+  version = "4.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpoint==${finalAttrs.version}";
-    hash = "sha256-c/d1e6WwqSbJWTtyR0mgvnU2zy5rtcPZGqfu5LSc+Ow=";
+    hash = "sha256-25AKGs6Zy4id30PmuPPg6vQqq1mbHmL6HF6z/yHS53U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/checkpoint";
