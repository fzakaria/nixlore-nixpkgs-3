From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.13.0 -> 2.14.0
Date: Sat, 19 Dec 2026 10:18:45 +0000
Message-ID: <604595.patch.fd441fb187c0@nixpkgs.nixlore.dev>
In-Reply-To: <604595@nixpkgs.nixlore.dev>
References: <604595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604595/commits/fd441fb187c0aad11b6fe9000f107405f1dafde4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index a605e816e454..5d8676b70544 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.13.0";
+  version = "2.14.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qqkd/RBenrOWX1qnvvy0PdTkq/vJOHAIniJDXUSXKm4=";
+    hash = "sha256-8VwnQEr7a2pZUUOBkFFrKimSULYYgzfgc9p+5DL3d30=";
   };
 
-  npmDepsHash = "sha256-Z7p6uEnlvADaLLmOpedujGR01VK1Pw+zqJa7P2891m0=";
+  npmDepsHash = "sha256-ROL1vr/4+duXW1IGOM9/OSlv+gdFIMlaVBhDkwNnuIU=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
