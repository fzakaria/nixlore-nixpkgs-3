From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Tue, 06 Nov 2018 11:42:01 +0000
Message-ID: <49815.rc231091295@nixpkgs.nixlore.dev>
In-Reply-To: <49815.rc231029798@nixpkgs.nixlore.dev>
References: <49815@nixpkgs.nixlore.dev> <49815.rc231029798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815#discussion_r231091295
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

I was taken by this as well. gocode-gomod is a fork of gocode with support for Go modules. Unfortunately, neither project can replace the other!

See gocode README https://github.com/mdempsky/gocode#githubcommdempskygocode
