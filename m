From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.vod: 1.11.2 -> 1.11.4
Date: Mon, 07 Dec 2026 20:14:59 +0000
Message-ID: <598908.patch.891adc5de509@nixpkgs.nixlore.dev>
In-Reply-To: <598908@nixpkgs.nixlore.dev>
References: <598908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598908/commits/891adc5de5096adf59db5e8dc85a3c495c712fff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
