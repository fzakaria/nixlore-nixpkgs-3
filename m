From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.vod: 1.11.4 -> 1.11.5
Date: Wed, 30 Dec 2026 19:37:27 +0000
Message-ID: <609545.patch.fcde9c0528fe@nixpkgs.nixlore.dev>
In-Reply-To: <609545@nixpkgs.nixlore.dev>
References: <609545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609545/commits/fcde9c0528fe104b9c9e04e23e0df5f6be74fedd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/vod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/vod/package.nix b/pkgs/servers/http/nginx/modules/vod/package.nix
index 7a30a93b88a9..1d78b11ff440 100644
--- a/pkgs/servers/http/nginx/modules/vod/package.nix
+++ b/pkgs/servers/http/nginx/modules/vod/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "vod";
-  version = "1.11.4";
+  version = "1.11.5";
 
   src = fetchFromGitHub {
     owner = "dio-az";
     repo = "nginx-vod-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iUTWXUFcg6P1hAIU4PjFKCZMteidiRquZ7vwXCYWs/w=";
+    hash = "sha256-gRk9i8GLQQ6bjzwjgFNkjZtOC1cUJmFR1tnEl37Zf5I=";
   };
 
   postPatch = ''
