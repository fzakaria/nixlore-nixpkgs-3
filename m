From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] xfce4-netload-plugin: 1.5.0 -> 1.5.1
Date: Sun, 27 Dec 2026 15:39:08 +0000
Message-ID: <608103.patch.fa758ba670ee@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/fa758ba670eefe6965e94afd0937d22c0649dd81
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-netload-plugin/-/compare/xfce4-netload-plugin-1.5.0...xfce4-netload-plugin-1.5.1
---
 pkgs/by-name/xf/xfce4-netload-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-netload-plugin/package.nix b/pkgs/by-name/xf/xfce4-netload-plugin/package.nix
index 43d64ea5672a..4ea28a90007a 100644
--- a/pkgs/by-name/xf/xfce4-netload-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-netload-plugin/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-netload-plugin";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-netload-plugin";
     tag = "xfce4-netload-plugin-${finalAttrs.version}";
-    hash = "sha256-iZnfPCOHg0+eo8ubfIsweH2T/DSLeL2Q+giWK/Vkpko=";
+    hash = "sha256-R6RFjg9nGj14F37r/m8k7LkWlAOFvYp3fcaHhDFoqRY=";
   };
 
   strictDeps = true;
