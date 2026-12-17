From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.7.0 -> 19.7.1
Date: Thu, 17 Dec 2026 19:09:38 +0000
Message-ID: <603891.patch.cc4edbcad0da@nixpkgs.nixlore.dev>
In-Reply-To: <603891@nixpkgs.nixlore.dev>
References: <603891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603891/commits/cc4edbcad0da5924a3753f0b97d674a8c752cee7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.7.0...v19.7.1

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.7.1
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 0f9197dd418d..084c6f1c1bd5 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.7.0";
+  version = "19.7.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-boTTS6Y9ZhNMQYoZVz8BOzJHTlGIkPQz2SFevGBkRFg=";
+    hash = "sha256-MTVyBgYnsmG/wUEg4fsw8rPD7ruf3+WOyta2pO9kmec=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-cskKX4hpunw/BJNL3FsUGfKTRclMhqW+CLPzy3/tUVQ=";
+    hash = "sha256-2fReTffd883zSniiDOGVX+igvW6NXQcVNdVdXAJq0hs=";
   };
 
   postPatch = ''
