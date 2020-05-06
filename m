From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] themix-{gui,icons-papirus,theme-oomox}: remove trailing white spaces
Date: Wed, 06 May 2020 04:52:52 +0000
Message-ID: <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/76132f05251e8acae47e594a0c3f7d707d49d79a
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/gui/default.nix           | 2 +-
 pkgs/applications/misc/themix/gui/unwrapped.nix         | 2 +-
 pkgs/applications/misc/themix/icons-papirus/default.nix | 2 +-
 pkgs/applications/misc/themix/theme-oomox/default.nix   | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/themix/gui/default.nix b/pkgs/applications/misc/themix/gui/default.nix
index 56b2dc7bf94f..e438cfc822dc 100644
--- a/pkgs/applications/misc/themix/gui/default.nix
+++ b/pkgs/applications/misc/themix/gui/default.nix
@@ -3,7 +3,7 @@
 let
   unwrappedWithPlugins = symlinkJoin {
     name = unwrapped.name + "-oomox-root";
-    paths = [ unwrapped ] ++ plugins; 
+    paths = [ unwrapped ] ++ plugins;
   };
 in
 
diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
index be61aa2e8fff..18c14e94f498 100644
--- a/pkgs/applications/misc/themix/gui/unwrapped.nix
+++ b/pkgs/applications/misc/themix/gui/unwrapped.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   '';
 
   # No tests
-  doCheck = false; 
+  doCheck = false;
 
   installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
diff --git a/pkgs/applications/misc/themix/icons-papirus/default.nix b/pkgs/applications/misc/themix/icons-papirus/default.nix
index 8929ee585971..c74419ff5d57 100644
--- a/pkgs/applications/misc/themix/icons-papirus/default.nix
+++ b/pkgs/applications/misc/themix/icons-papirus/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   '';
 
   # No tests
-  doCheck = false; 
+  doCheck = false;
 
   installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
index 9b60f37103fc..69111d926fe2 100644
--- a/pkgs/applications/misc/themix/theme-oomox/default.nix
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   '';
 
   # No tests
-  doCheck = false; 
+  doCheck = false;
 
   makefile = "Makefile_oomox_plugin";
 
