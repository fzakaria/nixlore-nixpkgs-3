From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.njs: 1.0.1 -> 1.0.3
Date: Thu, 22 Oct 2026 12:06:42 +0000
Message-ID: <577340.patch.83d8ab61821d@nixpkgs.nixlore.dev>
In-Reply-To: <577340@nixpkgs.nixlore.dev>
References: <577340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577340/commits/83d8ab61821d5d4111550c61e08b117e8989eb90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/njs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index e09ec1979302..d4397764c2b5 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -10,13 +10,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "njs";
-  version = "1.0.1";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "njs";
     tag = finalAttrs.version;
-    hash = "sha256-6KlaJAxyi0/6yGzc68kSa7X/5WrBfI2Vpi0fe+spoD0=";
+    hash = "sha256-2c6FgJchkSQzHENAeclaf6xr7Z+/36xRfxYztuJpHto=";
   };
 
   preConfigure = ''
