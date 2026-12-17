From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.cache-purge: 4.0.2 -> 4.0.4
Date: Thu, 17 Dec 2026 17:54:08 +0000
Message-ID: <603864.patch.0e31fefc0643@nixpkgs.nixlore.dev>
In-Reply-To: <603864@nixpkgs.nixlore.dev>
References: <603864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603864/commits/0e31fefc0643040229561baee20b3fc5e1472f91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/cache-purge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/cache-purge/package.nix b/pkgs/servers/http/nginx/modules/cache-purge/package.nix
index 4371992fe97f..ee6f07839d1c 100644
--- a/pkgs/servers/http/nginx/modules/cache-purge/package.nix
+++ b/pkgs/servers/http/nginx/modules/cache-purge/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "cache-purge";
-  version = "4.0.2";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "nginx-modules";
     repo = "ngx_cache_purge";
     tag = finalAttrs.version;
-    hash = "sha256-StZWsatlHcDyIG+9rfgvsPk3V/7gRqxHGrHpO8MJWYk=";
+    hash = "sha256-5/fJEVoZysDBGQmYhrGIJf8OEOcDV2CEWPPRaLvpFFc=";
   };
 
   meta = {
