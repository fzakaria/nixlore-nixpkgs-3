From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-cli: 0.4.45 -> 0.5.2
Date: Wed, 16 Dec 2026 17:45:20 +0000
Message-ID: <603302.patch.ceef01c54a25@nixpkgs.nixlore.dev>
In-Reply-To: <603302@nixpkgs.nixlore.dev>
References: <603302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603302/commits/ceef01c54a254441dc2b711d1625583ff27d5387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index 9d75b76d0d06..10d0150f21d7 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-cli";
-  version = "0.4.45";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "cli==${finalAttrs.version}";
-    hash = "sha256-VYX7IyBWXSxvbrydrq3vs4I+X7z3raAOm/uqyzo204Q=";
+    hash = "sha256-lCD5W4Xy8W3edkaj076g7beCo5G2Nr6ANc+TdNlvX8Q=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/cli";
