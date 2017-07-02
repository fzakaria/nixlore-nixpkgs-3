From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Include fzf shell scripts in output
Date: Sun, 02 Jul 2017 22:32:58 +0000
Message-ID: <27058.rc125194118@nixpkgs.nixlore.dev>
In-Reply-To: <27058.rc125193719@nixpkgs.nixlore.dev>
References: <27058@nixpkgs.nixlore.dev> <27058.rc125193719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27058#discussion_r125194118
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -39,6 +39,7 @@ buildGoPackage rec {
>      cp -r $src/man/man1 $man/share/man
>      mkdir -p $out/share/vim-plugins
>      ln -s $out/share/go/src/github.com/junegunn/fzf $out/share/vim-plugins/${name}
> +    cp -R $src/shell $out/share/shell

Could you not be a dick and make a sentence please ?
