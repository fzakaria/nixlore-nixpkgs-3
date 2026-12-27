From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] xfce4-clipman-plugin: 1.7.0 -> 1.7.1
Date: Sun, 27 Dec 2026 15:38:59 +0000
Message-ID: <608103.patch.adc1e556c00e@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/adc1e556c00e8a3097f85dfabc393f6848ba9166
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-clipman-plugin/-/compare/xfce4-clipman-plugin-1.7.0...xfce4-clipman-plugin-1.7.1
---
 pkgs/by-name/xf/xfce4-clipman-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
index e00f688648c7..8b5137c9741d 100644
--- a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-clipman-plugin";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-clipman-plugin";
     tag = "xfce4-clipman-plugin-${finalAttrs.version}";
-    hash = "sha256-w9axHJJnTQrkN9s3RQyvkOcK0FOqsvWpoJ+UCDntnZk=";
+    hash = "sha256-6j6i099DKT/aojsCufQE2ZK+D/DpLf1+Kvj4S6ihfZg=";
   };
 
   strictDeps = true;
