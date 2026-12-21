From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-git: 2.7.0 -> 2.9.0
Date: Mon, 21 Dec 2026 07:49:59 +0000
Message-ID: <605375.patch.5126c77d90a1@nixpkgs.nixlore.dev>
In-Reply-To: <605375@nixpkgs.nixlore.dev>
References: <605375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605375/commits/5126c77d90a1a49c4ab9e98668222551b6beaa84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index 875e8e44db77..d66783bcbe1a 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-git";
-  version = "2.7.0";
+  version = "2.9.0";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cqwLeXPUvDR/4HMYhJYJG0Ny4kpKKz8G7nJqIGUkPr4=";
+    hash = "sha256-3P4WN6PTG/rRmLlijoP5uvgKIy6mJ2NYBnIuRxGJkp8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/git/";
