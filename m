From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.spnego-http-auth: 1.1.1-unstable-2023-04-14 -> 1.1.4
Date: Tue, 11 Aug 2026 11:28:14 +0000
Message-ID: <551442.patch.ec9dcd4e0ad6@nixpkgs.nixlore.dev>
In-Reply-To: <551442@nixpkgs.nixlore.dev>
References: <551442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551442/commits/ec9dcd4e0ad69894c5b7b6806f085f6265e31705
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix b/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
index fcc8cfc0556f..cbb94091fa37 100644
--- a/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
+++ b/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
@@ -7,7 +7,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "spnego-http-auth";
-  version = "1.1.1-unstable-2023-04-14";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "stnoonan";
