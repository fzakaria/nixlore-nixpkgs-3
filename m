From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Fri, 20 Dec 2019 05:37:34 +0000
Message-ID: <76056.rc360233816@nixpkgs.nixlore.dev>
In-Reply-To: <76056.rc360171560@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.rc360171560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360233816
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -105,7 +105,7 @@ let
>      to run all update scripts for all packages that lists \`garbas\` as a maintainer
>      and have \`updateScript\` defined, or:
>  
> -        % nix-shell maintainers/scripts/update.nix --argstr package garbas
> +        % nix-shell maintainers/scripts/update.nix --argstr package gnome3

no, it is real typo. Your suggested variant is already listed https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix#L103-L111
