From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.189.4 -> 1.190.0
Date: Mon, 14 Dec 2026 22:03:03 +0000
Message-ID: <602510.patch.6f383954e250@nixpkgs.nixlore.dev>
In-Reply-To: <602510@nixpkgs.nixlore.dev>
References: <602510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602510/commits/6f383954e2505666c6d16f4c9d7bd4d326a7bb0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.189.4...v1.190.0

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.190.0
---
 pkgs/by-name/qo/qovery-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 88d72a84de1c..1b888eb7506a 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.189.4";
+  version = "1.190.0";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rx54+EGYFzpsjdW9yOFfR++bkTHfW0I+3RwVZTXO6aU=";
+    hash = "sha256-gzLuRz/S/TgGlPRRPrRoPAlLj07uNt2SGbn0DFLCOhY=";
   };
 
-  vendorHash = "sha256-N+LGNeqo0rEa+XHO8lDU+t5b9gbQg60xVga8kBn3Yw4=";
+  vendorHash = "sha256-DKVmWARwAAYQHRrN/sOqW4jEUNwMHiJanai+OR8LaEc=";
 
   env.CGO_ENABLED = 0;
 
