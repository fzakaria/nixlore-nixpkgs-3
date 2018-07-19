From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deoplete-nvim: 2018-06-17 -> 2018-07-16
Date: Thu, 19 Jul 2018 15:08:40 +0000
Message-ID: <43815.patch.56778f42ca2f@nixpkgs.nixlore.dev>
In-Reply-To: <43815@nixpkgs.nixlore.dev>
References: <43815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43815/commits/56778f42ca2f7543135a43195064636648f46ca1
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 0085e9280a92..d77172df2463 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -455,11 +455,11 @@ let
   };
 
   deoplete-nvim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "deoplete-nvim-2018-06-17";
+    name = "deoplete-nvim-2018-07-16";
     src = fetchgit {
-      url = "https://github.com/Shougo/deoplete.nvim";
-      rev = "62078d04aea43aceb7cbdcfc4b22cf8f7767f614";
-      sha256 = "1gc6hl3yi7h2mzw2sf1phnaphwmalyfqd6lfzmzq0lzf111mq9r3";
+      url = "git://github.com/Shougo/deoplete.nvim";
+      rev = "96fb777feeb2ddec46539cba2df501239db6512e";
+      sha256 = "0ymq5j06k4apr5kznydyjx72cyhr02vlxvamv4fybw1hvvsiqlir";
     };
     dependencies = [];
 
