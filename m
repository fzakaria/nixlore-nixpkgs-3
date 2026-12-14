From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.189.4 -> 1.190.0
Date: Mon, 14 Dec 2026 19:33:59 +0000
Message-ID: <602437.patch.6e2f93253f7f@nixpkgs.nixlore.dev>
In-Reply-To: <602437@nixpkgs.nixlore.dev>
References: <602437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602437/commits/6e2f93253f7f8e699b029426f13daf31aeeb6a76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
