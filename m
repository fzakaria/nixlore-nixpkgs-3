From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: vim-plug, fixes and updates
Date: Mon, 17 Sep 2018 12:28:08 +0000
Message-ID: <46751.rc218048518@nixpkgs.nixlore.dev>
In-Reply-To: <46751.rc218048015@nixpkgs.nixlore.dev>
References: <46751@nixpkgs.nixlore.dev> <46751.rc218048015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46751#discussion_r218048518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -194,6 +195,18 @@ let
>          execute pathogen#infect('${pluginsEnv}/{}')
>        '');
>  
> +      /* vim-plug is an extremely popular vim plugin manager.

At minimum mentioned it there as an option and add your linked example.
