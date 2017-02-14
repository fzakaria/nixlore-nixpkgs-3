From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix documentation.
Date: Tue, 14 Feb 2017 07:31:56 +0000
Message-ID: <22776.patch.021a591dc4f7@nixpkgs.nixlore.dev>
In-Reply-To: <22776@nixpkgs.nixlore.dev>
References: <22776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22776/commits/021a591dc4f7cd57a59682269f4d42bab1e9c7b6
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 75dea249dc0c..4b754f15c0fa 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -20,9 +20,9 @@ vim-with-plugins in PATH:
     # store your plugins in Vim packages
     vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
       # loaded on launch
-      start = [ youcompleteme fugitive ]
+      start = [ youcompleteme fugitive ];
       # manually loadable by calling `:packadd $plugin-name`
-      opt = [ phpCompletion elm-vim ]
+      opt = [ phpCompletion elm-vim ];
       # To automatically load a plugin when opening a filetype, add vimrc lines like:
       # autocmd FileType php :packadd phpCompletion
     };
