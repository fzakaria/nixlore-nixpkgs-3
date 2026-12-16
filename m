From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edhm-ui: 3.0.75 -> 3.0.76
Date: Wed, 16 Dec 2026 20:23:17 +0000
Message-ID: <603394.patch.4aa5ff191407@nixpkgs.nixlore.dev>
In-Reply-To: <603394@nixpkgs.nixlore.dev>
References: <603394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603394/commits/4aa5ff19140782a8a4269d3636cade026cf77537
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 064f3098ef8c68263630a0e8aa9c3e613f7e0ab9)
---
 pkgs/by-name/ed/edhm-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index f0a32315ecb3..fb78c816bd39 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edhm-ui";
-  version = "3.0.75";
+  version = "3.0.76";
 
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${finalAttrs.version}/edhm-ui-v3-linux-x64.zip";
-    hash = "sha256-hc3rF641jdk+qPKyiy6KKMU4xHz2hwE3GS7nyajP5BY=";
+    hash = "sha256-S/F41mbHkgBXVPcsCTJTIs97AtUCZqTtj1yDlk2oSRo=";
   };
 
   nativeBuildInputs = [
