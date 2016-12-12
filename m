From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptly: add bash completion
Date: Mon, 12 Dec 2016 00:36:20 +0000
Message-ID: <21046.rc91870822@nixpkgs.nixlore.dev>
In-Reply-To: <21046.rc91860340@nixpkgs.nixlore.dev>
References: <21046@nixpkgs.nixlore.dev> <21046.rc91860340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21046#discussion_r91870822
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aptly/default.nix b/pkgs/tools/misc/aptly/default.nix
> @@ -33,8 +33,8 @@ buildGoPackage {
>  
>    postInstall = ''
>      rm $bin/bin/man
> -    mkdir -p $out/etc/bash_completion.d
> -    ln -s ${aptlyCompletionSrc}/aptly $out/etc/bash_completion.d
> +    mkdir -p $out/share/bash-completion/completions
> +    ln -s ${aptlyCompletionSrc}/aptly $out/share/bash-completion/completions

Tnx!
