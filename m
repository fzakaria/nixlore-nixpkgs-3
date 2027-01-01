From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] vimPlugins.vimtex: 2.18 -> 3.0
Date: Fri, 01 Jan 2027 23:55:59 +0000
Message-ID: <610364.patch.16aeb4902d9d@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/16aeb4902d9d0e2c4d79de25c447f809bc74c5b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4fbda4441f88..1ac53f8c5e2c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -25745,14 +25745,14 @@ final: prev: {
 
   vimtex = buildVimPlugin {
     pname = "vimtex";
-    version = "2.18";
+    version = "3.0";
     src = fetchFromGitHub {
-      owner = "lervag";
+      owner = "NvimTeX";
       repo = "vimtex";
-      tag = "v2.18";
-      hash = "sha256-8AYWjXAzaHJtYs0YEGtKjI52lyyYlpZRhmVOev4Tzs4=";
+      tag = "v3.0";
+      hash = "sha256-lOMUGZDHevZHj1XspXQsiIXeDbaAD0QFGGxtb/K/KRY=";
     };
-    meta.homepage = "https://github.com/lervag/vimtex/";
+    meta.homepage = "https://github.com/NvimTeX/vimtex/";
     meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
