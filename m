From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] python3Packages.langchain-core: 1.8.1 -> 1.9.7
Date: Tue, 22 Dec 2026 23:11:20 +0000
Message-ID: <606194.patch.e15f8561d61a@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/e15f8561d61ace6dd3402866e6f24d256eb1c916
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231120.cwN1dmNnPIRZ34GtzwdY-4e3vTIUwgsQNFSqdkbmvh0@z>

---
 pkgs/development/python-modules/langchain-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 21e81b08d981..c81e94114bc6 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-core";
-  version = "1.8.1";
+  version = "1.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${finalAttrs.version}";
-    hash = "sha256-Ke+HhhwZTsP3aUYnl3QMoO4GLrKWyL1vvo0SLDaX9IM=";
+    hash = "sha256-X1iw6Y/Xjxi9Ln65uAWdiPd8UXnL4rP5k/1Z9WsyFqM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/core";
