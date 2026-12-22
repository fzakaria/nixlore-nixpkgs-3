From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.13.0 -> 2.15.0
Date: Tue, 22 Dec 2026 18:34:09 +0000
Message-ID: <606054.patch.705bcc76b3e0@nixpkgs.nixlore.dev>
In-Reply-To: <606054@nixpkgs.nixlore.dev>
References: <606054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606054/commits/705bcc76b3e01b5f6970eaf0c95fbf93af61867e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihor-sokoliuk/mcp-searxng/compare/v2.13.0...v2.15.0

Changelog: https://github.com/ihor-sokoliuk/mcp-searxng/releases/tag/v2.15.0
---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index a605e816e454..5ba84f12ca59 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.13.0";
+  version = "2.15.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qqkd/RBenrOWX1qnvvy0PdTkq/vJOHAIniJDXUSXKm4=";
+    hash = "sha256-a/niWAkwTPNInnLA+alP2ypxEZhUw2MG72k6GuJZdSY=";
   };
 
-  npmDepsHash = "sha256-Z7p6uEnlvADaLLmOpedujGR01VK1Pw+zqJa7P2891m0=";
+  npmDepsHash = "sha256-FFoBLn0K207EbJnC5+Cr7J0KenAmgOrLMoLsMqSyt5c=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
