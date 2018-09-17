From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: vim-plug, fixes and updates
Date: Mon, 17 Sep 2018 12:26:25 +0000
Message-ID: <46751.rc218048015@nixpkgs.nixlore.dev>
In-Reply-To: <46751.patch.bd46155a8d9b@nixpkgs.nixlore.dev>
References: <46751@nixpkgs.nixlore.dev> <46751.patch.bd46155a8d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46751#discussion_r218048015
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

Can you also document this method in `doc/languages-frameworks/vim.section.md` ?
