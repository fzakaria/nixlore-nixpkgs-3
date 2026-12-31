From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.15.0 -> 2.16.0
Date: Thu, 31 Dec 2026 17:51:32 +0000
Message-ID: <609913.patch.7931c9fe071a@nixpkgs.nixlore.dev>
In-Reply-To: <609913@nixpkgs.nixlore.dev>
References: <609913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609913/commits/7931c9fe071aecf5ff65b80a2468babfb5e52e32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index 5ba84f12ca59..8255ecafec94 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.15.0";
+  version = "2.16.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a/niWAkwTPNInnLA+alP2ypxEZhUw2MG72k6GuJZdSY=";
+    hash = "sha256-Py3cTqXJ97FhW3A8g2ywFwfVCGFKppzOu2pNz9VAICY=";
   };
 
-  npmDepsHash = "sha256-FFoBLn0K207EbJnC5+Cr7J0KenAmgOrLMoLsMqSyt5c=";
+  npmDepsHash = "sha256-iESuVNoSPGWVZVBD1yXF7DqmRN7mVhOd33900GgLGik=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
