From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] xfce4-screensaver: 4.20.2 -> 4.20.3
Date: Fri, 25 Dec 2026 14:33:04 +0000
Message-ID: <607239.patch.673a482198aa@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/673a482198aad19fbe0d2fe384bbbee2b773d969
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-screensaver/-/compare/xfce4-screensaver-4.20.2...xfce4-screensaver-4.20.3
---
 pkgs/by-name/xf/xfce4-screensaver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-screensaver/package.nix b/pkgs/by-name/xf/xfce4-screensaver/package.nix
index fbf9e4485586..9c8cc387dde5 100644
--- a/pkgs/by-name/xf/xfce4-screensaver/package.nix
+++ b/pkgs/by-name/xf/xfce4-screensaver/package.nix
@@ -35,14 +35,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-screensaver";
-  version = "4.20.2";
+  version = "4.20.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-screensaver";
     tag = "xfce4-screensaver-${finalAttrs.version}";
-    hash = "sha256-zNA43ZrREZB5D0fNa+mmvtA9tDPxIMVpQsHzx/r+hzk=";
+    hash = "sha256-Al89IKdc0OzXzbqsgtI3APwfAo2bJ2eQtHN5tNgR2bY=";
   };
 
   strictDeps = true;
