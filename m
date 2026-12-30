From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar-archive-plugin: 0.6.0 -> 0.7.0
Date: Wed, 30 Dec 2026 09:28:26 +0000
Message-ID: <609354.patch.286831e88615@nixpkgs.nixlore.dev>
In-Reply-To: <609354@nixpkgs.nixlore.dev>
References: <609354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609354/commits/286831e88615c206e05fa7449f87897bcebca536
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin/-/compare/thunar-archive-plugin-0.6.0...thunar-archive-plugin-0.7.0
---
 pkgs/by-name/th/thunar-archive-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thunar-archive-plugin/package.nix b/pkgs/by-name/th/thunar-archive-plugin/package.nix
index 0a544de1728c..48db446b9549 100644
--- a/pkgs/by-name/th/thunar-archive-plugin/package.nix
+++ b/pkgs/by-name/th/thunar-archive-plugin/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "thunar-archive-plugin";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "thunar-plugins";
     repo = "thunar-archive-plugin";
     tag = "thunar-archive-plugin-${finalAttrs.version}";
-    hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
+    hash = "sha256-Cp7SGbufNv6qAk3ocEluj3WOlGwTh7q1evgWfaTwNtE=";
   };
 
   strictDeps = true;
