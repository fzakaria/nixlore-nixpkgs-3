From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-fetch: 2.7.0 -> 2.9.0
Date: Sun, 20 Dec 2026 16:26:27 +0000
Message-ID: <605113.patch.abe6b059bcd4@nixpkgs.nixlore.dev>
In-Reply-To: <605113@nixpkgs.nixlore.dev>
References: <605113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605113/commits/abe6b059bcd45e2f3b8f44460d4f30e00ad86305
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 2e9b19a49ef3..4b364f597e5f 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2.7.0";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cqwLeXPUvDR/4HMYhJYJG0Ny4kpKKz8G7nJqIGUkPr4=";
+    hash = "sha256-3P4WN6PTG/rRmLlijoP5uvgKIy6mJ2NYBnIuRxGJkp8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/fetch/";
