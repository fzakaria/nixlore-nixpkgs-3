From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/53] python3Packages.langchain-fireworks: 1.8.0 -> 1.8.3
Date: Thu, 19 Nov 2026 16:45:11 +0000
Message-ID: <590520.patch.f82059d22f7d@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/f82059d22f7db17fffadb0dc7b30c7a24648b0f4
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-fireworks/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 11249a9b0422..c7067574c2d6 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-fireworks";
-  version = "1.8.0";
+  version = "1.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${finalAttrs.version}";
-    hash = "sha256-HdvLQHazyvh9E0EGnX6GPAVFTiW6FDpsRQO7fTqc3ZE=";
+    hash = "sha256-jIEPYZmj0uHlcI05m7XhXaMgnQa9AJtza29hK29zmqU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/fireworks";
