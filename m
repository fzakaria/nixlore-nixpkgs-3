From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] xfce4-panel-profiles: 1.1.1 -> 1.1.2
Date: Fri, 25 Dec 2026 14:33:03 +0000
Message-ID: <607239.patch.7fb8820eb801@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/7fb8820eb80175ec1f05726fcad1b6aacf7ef9aa
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-panel-profiles/-/compare/xfce4-panel-profiles-1.1.1...xfce4-panel-profiles-1.1.2
---
 pkgs/by-name/xf/xfce4-panel-profiles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-panel-profiles/package.nix b/pkgs/by-name/xf/xfce4-panel-profiles/package.nix
index 2cb7dea4c316..8b1deb775440 100644
--- a/pkgs/by-name/xf/xfce4-panel-profiles/package.nix
+++ b/pkgs/by-name/xf/xfce4-panel-profiles/package.nix
@@ -24,14 +24,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-panel-profiles";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-panel-profiles";
     rev = "xfce4-panel-profiles-${finalAttrs.version}";
-    hash = "sha256-4sUNlabWp6WpBlePVFHejq/+TXiJYSQTnZFp5B258Wc=";
+    hash = "sha256-xHBjzgYkJIYaVmz2QzRK4Pk3Qsb/n6OInDc+fmU6tgY=";
   };
 
   nativeBuildInputs = [
