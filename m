From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] xfce4-verve-plugin: 2.1.0 -> 2.1.1
Date: Sun, 27 Dec 2026 15:39:14 +0000
Message-ID: <608103.patch.6808dd6dcfa9@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/6808dd6dcfa9dd0645d823783c290512a23ff478
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-verve-plugin/-/compare/xfce4-verve-plugin-2.1.0...xfce4-verve-plugin-2.1.1
---
 pkgs/by-name/xf/xfce4-verve-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-verve-plugin/package.nix b/pkgs/by-name/xf/xfce4-verve-plugin/package.nix
index eb046b9fd660..df57815c4b8f 100644
--- a/pkgs/by-name/xf/xfce4-verve-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-verve-plugin/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-verve-plugin";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-verve-plugin";
     tag = "xfce4-verve-plugin-${finalAttrs.version}";
-    hash = "sha256-mxSjYBeBc2HjdTFVdZSVdspAQTEyS+uQA6K17lJoLlc=";
+    hash = "sha256-WWGnV7oquW5kKQlAeI5lKFeeyk/zpfhQHfRx5Zfz+cs=";
   };
 
   strictDeps = true;
