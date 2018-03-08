From: "John Children" <john@infosum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LanguageClient-neovim: 2017-12-05 -> 2018-03-06
Date: Thu, 08 Mar 2018 16:47:00 +0000
Message-ID: <36538.patch.027822fc1d89@nixpkgs.nixlore.dev>
In-Reply-To: <36538@nixpkgs.nixlore.dev>
References: <36538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36538/commits/027822fc1d89e74a22e790a6648db1fb3cde89a6
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 78aed2aa833c..501b106e0205 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -599,11 +599,11 @@ rec {
   };
 
   LanguageClient-neovim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "LanguageClient-neovim-2017-12-05";
+    name = "LanguageClient-neovim-2018-03-06";
     src = fetchgit {
       url = "https://github.com/autozimu/LanguageClient-neovim";
-      rev = "eac16849eb5cb5592cf043fa222282a7082f257b";
-      sha256 = "07j7zm8xbvsanr9ghwxaw88m0kfr0ih262g299n5rr972s93wpg6";
+      rev = "fbc46862af7fa254f74f1108149fd0669c46f1ad";
+      sha256 = "1wrrmikriyw8an8hn7240igcaca9a0ykh1j0dfy45kslxkmqkk3r";
     };
     dependencies = [];
 
