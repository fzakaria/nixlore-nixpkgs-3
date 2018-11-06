From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Tue, 06 Nov 2018 15:34:42 +0000
Message-ID: <49815.rc231170692@nixpkgs.nixlore.dev>
In-Reply-To: <49815.rc231029798@nixpkgs.nixlore.dev>
References: <49815@nixpkgs.nixlore.dev> <49815.rc231029798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815#discussion_r231170692
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -261,6 +261,9 @@ with generated;
>        asmfmt
>        delve
>        errcheck
> +      go-tools
> +      gocode
> +      gocode-gomod

yes, it is. it installs it [here](
https://github.com/fatih/vim-go/blob/8513febab5c698553acc7ac33f4185fb2da664d2/plugin/go.vim#L50) and uses it [here](
https://github.com/fatih/vim-go/blob/ab0eb131ae5f3e2b7c069291488d6636cc717843/autoload/go/complete.vim#L14).
