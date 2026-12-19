From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/55] home-assistant-custom-lovelace-modules.toothbrush-card: 0.40.0 -> 0.41.0
Date: Sat, 19 Dec 2026 22:24:23 +0000
Message-ID: <604828.patch.3b48198cdcd9@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/3b48198cdcd9b59d26f75d94fba1bdad5aec9d58
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222423.pb18AOmUvN0yazQz79xbeywj21uSC8TUMjjMiZF4Epo@z>

Diff: https://github.com/mtheli/toothbrush-card/compare/v0.40.0...v0.41.0

Changelog: https://github.com/mtheli/toothbrush-card/releases/tag/v0.41.0
---
 .../custom-lovelace-modules/toothbrush-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index e0df9c188b8c..d8d52a06b68b 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "toothbrush-card";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "mtheli";
     repo = "toothbrush-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RdjsYJfsxEe1G4kKHTZE1kIgxAou2sLD04De1oNZnWo=";
+    hash = "sha256-1YlWw1mEsQNFYZHA1RpICukXKq59XsKt0qhSb0oT0uM=";
   };
 
-  npmDepsHash = "sha256-5lw8EmIcUj1V2esTcNL3545eu2uWIup5SwEJOHCRp0Q=";
+  npmDepsHash = "sha256-UHvztOKYZzAttpQFwlrpJAY5JQiw+opyyRuAyx2ci/4=";
 
   postPatch = ''
     # do not embed build time
