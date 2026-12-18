From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] vimPlugins.incline-nvim: 0.1.0 -> 0.1.0-unstable-2026-05-07
Date: Fri, 18 Dec 2026 23:03:04 +0000
Message-ID: <604439.patch.c848442b13b9@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/c848442b13b9d930e60874a454f3ca4ffd34869c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incline-nvim seems to no longer publish versioned releases.
v0.1.0 is the latest tag. Track the main branch instead so
the vimPluginUpdater follows upstream development.
---
 pkgs/applications/editors/vim/plugins/generated.nix    | 6 +++---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 302e2af3851e..0693e17f6820 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8013,12 +8013,12 @@ final: prev: {
 
   incline-nvim = buildVimPlugin {
     pname = "incline.nvim";
-    version = "0.1.0";
+    version = "0.1.0-unstable-2026-05-07";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "incline.nvim";
-      tag = "v0.1.0";
-      hash = "sha256-2qXhaaTpw8HTAGoD+Fe/ZQkDqRHQK0IMANDop+fwAY8=";
+      rev = "debd628e9395f7a9da57bdc31ce75ca6b40a880b";
+      hash = "sha256-UIlrWiym/wO7olXX3W3HQBAuISzzKS4qp2/gprXnb0g=";
     };
     meta.homepage = "https://github.com/b0o/incline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 9a684e7212eb..96a427821d64 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -571,7 +571,7 @@ https://github.com/HakonHarnes/img-clip.nvim/,,
 https://github.com/lewis6991/impatient.nvim/,,
 https://github.com/backdround/improved-search.nvim/,,
 https://github.com/smjonas/inc-rename.nvim/,,
-https://github.com/b0o/incline.nvim/,,
+https://github.com/b0o/incline.nvim/,main,
 https://github.com/nishigori/increment-activator/,,
 https://github.com/haya14busa/incsearch-easymotion.vim/,,
 https://github.com/haya14busa/incsearch.vim/,,
