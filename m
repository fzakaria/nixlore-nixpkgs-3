From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.arcanist-vim: init at 2016-05-27
Date: Wed, 12 Feb 2020 19:21:58 +0000
Message-ID: <79312.c585373586@nixpkgs.nixlore.dev>
In-Reply-To: <79312@nixpkgs.nixlore.dev>
References: <79312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79312#issuecomment-585373586
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes the failure, should I apply it @jonringer ?

```patch
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 0fc5edffe48..3081f2383f2 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -30,7 +30,6 @@ bogado/file-line
 bohlender/vim-smt2
 brennanfee/vim-gui-position
 bronson/vim-trailing-whitespace
-brooth/far.vim
 carlitux/deoplete-ternjs
 ccarpita/rtorrent-syntax-file
 cespare/vim-toml
```
