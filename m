From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] xfce4-notes-plugin: 1.12.0 -> 1.12.1
Date: Sun, 27 Dec 2026 15:39:09 +0000
Message-ID: <608103.patch.cc18441f06f7@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/cc18441f06f7b7cb55a80a4208c780bf12edddb6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-notes-plugin/-/compare/xfce4-notes-plugin-1.12.0...xfce4-notes-plugin-1.12.1
---
 pkgs/by-name/xf/xfce4-notes-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-notes-plugin/package.nix b/pkgs/by-name/xf/xfce4-notes-plugin/package.nix
index 61dedff5b9a1..ae17d9a69baa 100644
--- a/pkgs/by-name/xf/xfce4-notes-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-notes-plugin/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-notes-plugin";
-  version = "1.12.0";
+  version = "1.12.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-notes-plugin";
     tag = "xfce4-notes-plugin-${finalAttrs.version}";
-    hash = "sha256-q8XQSLhnD7rnRfmNEunc4rKpFSWg9Ja4W7fs5lrnhZ0=";
+    hash = "sha256-5rAWLNcFgXNJPYfUtUqSKe97jnXGHOh6z8ZAhYlaxE8=";
   };
 
   strictDeps = true;
