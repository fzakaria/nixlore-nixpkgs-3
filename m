From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.toothbrush-card: 0.41.0 -> 0.44.0
Date: Tue, 22 Dec 2026 20:54:01 +0000
Message-ID: <606136.patch.ba14b97fe7f4@nixpkgs.nixlore.dev>
In-Reply-To: <606136@nixpkgs.nixlore.dev>
References: <606136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606136/commits/ba14b97fe7f438daffaccbbdca891d8916199156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtheli/toothbrush-card/compare/v0.41.0...v0.44.0

Changelog: https://github.com/mtheli/toothbrush-card/releases/tag/v0.44.0
---
 .../custom-lovelace-modules/toothbrush-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index d8d52a06b68b..2de010cbc6a2 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "toothbrush-card";
-  version = "0.41.0";
+  version = "0.44.0";
 
   src = fetchFromGitHub {
     owner = "mtheli";
     repo = "toothbrush-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1YlWw1mEsQNFYZHA1RpICukXKq59XsKt0qhSb0oT0uM=";
+    hash = "sha256-M0a+CSMXaroEOJrpZbhWWoC8kIM1RYPfuyqmxvsih8I=";
   };
 
-  npmDepsHash = "sha256-UHvztOKYZzAttpQFwlrpJAY5JQiw+opyyRuAyx2ci/4=";
+  npmDepsHash = "sha256-qDU2OxUKuDoZhA7BQmBK424sTwNty/YTh3u7P99M3PQ=";
 
   postPatch = ''
     # do not embed build time
