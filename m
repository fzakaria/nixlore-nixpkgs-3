From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Mon, 11 Jun 2018 20:09:40 +0000
Message-ID: <33060.rc194531380@nixpkgs.nixlore.dev>
In-Reply-To: <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev> <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#discussion_r194531380
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -4,6 +4,7 @@
>  , xkb_switch, rustracerd, fzf, skim
>  , python3, boost, icu, ncurses
>  , ycmd, makeWrapper, rake
> +, lua51Packages, ncurses, zlib, llvm_39

Looks like meanwhile `ncurses` was already added to the inputs for something else.
