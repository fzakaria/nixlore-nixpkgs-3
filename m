From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/92] nginxModules.vod: 1.11.2 -> 1.11.4
Date: Fri, 18 Dec 2026 20:43:32 +0000
Message-ID: <604396.patch.77bf08081781@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/77bf080817816510a0b80cac3d82fb40d51aa1a5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 891adc5de5096adf59db5e8dc85a3c495c712fff)
---
 pkgs/servers/http/nginx/modules/vod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/vod/package.nix b/pkgs/servers/http/nginx/modules/vod/package.nix
index 465e3b9c0be4..7a30a93b88a9 100644
--- a/pkgs/servers/http/nginx/modules/vod/package.nix
+++ b/pkgs/servers/http/nginx/modules/vod/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "vod";
-  version = "1.11.2";
+  version = "1.11.4";
 
   src = fetchFromGitHub {
     owner = "dio-az";
     repo = "nginx-vod-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ysgNA3pp4+ycFmHQoHvPF8UvXBqQmI80+w/VHEM5W/Y=";
+    hash = "sha256-iUTWXUFcg6P1hAIU4PjFKCZMteidiRquZ7vwXCYWs/w=";
   };
 
   postPatch = ''
