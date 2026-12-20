From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.toothbrush-card: 0.40.0 -> 0.41.1
Date: Sun, 20 Dec 2026 01:37:30 +0000
Message-ID: <604893.patch.2c8a9450f8a1@nixpkgs.nixlore.dev>
In-Reply-To: <604893@nixpkgs.nixlore.dev>
References: <604893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604893/commits/2c8a9450f8a16a4052e2a76127ffe9fa89ff8ed0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/toothbrush-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index e0df9c188b8c..a6a06903fd70 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "toothbrush-card";
-  version = "0.40.0";
+  version = "0.41.1";
 
   src = fetchFromGitHub {
     owner = "mtheli";
     repo = "toothbrush-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RdjsYJfsxEe1G4kKHTZE1kIgxAou2sLD04De1oNZnWo=";
+    hash = "sha256-5fO4zbQpIjygfmTIBH8R8jDQCGjgwLOzJn2OUgMVgSU=";
   };
 
-  npmDepsHash = "sha256-5lw8EmIcUj1V2esTcNL3545eu2uWIup5SwEJOHCRp0Q=";
+  npmDepsHash = "sha256-On5K+QkzxtcBjpJbIX1k0WExm4wX/amEZHfjkR4c8HA=";
 
   postPatch = ''
     # do not embed build time
