From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.modsecurity: 1.0.4 -> 1.0.5
Date: Thu, 17 Dec 2026 17:51:54 +0000
Message-ID: <603862.patch.99d76225b542@nixpkgs.nixlore.dev>
In-Reply-To: <603862@nixpkgs.nixlore.dev>
References: <603862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603862/commits/99d76225b5429f02d78cd60e3e163160023e637a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/modsecurity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/modsecurity/package.nix b/pkgs/servers/http/nginx/modules/modsecurity/package.nix
index ec3cd5fa0d3c..aa4b4eaf19c0 100644
--- a/pkgs/servers/http/nginx/modules/modsecurity/package.nix
+++ b/pkgs/servers/http/nginx/modules/modsecurity/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "modsecurity";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "ModSecurity-nginx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pOHn4lHISqRspbRxtB4XpbEydeKVlXpvEVHzSbuLp/s=";
+    hash = "sha256-YBkB/EXzUBaAq5u232bCNP7S4RImwAEOQ/8ViLRXF2Y=";
   };
 
   buildInputs = [
