From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Sun, 09 Jun 2019 18:35:14 +0000
Message-ID: <62899.rc291845633@nixpkgs.nixlore.dev>
In-Reply-To: <62899.rc291845519@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev> <62899.rc291845519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r291845633
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/README.md b/pkgs/development/compilers/elm/packages/README.md
> @@ -0,0 +1,25 @@
> [...]
> +## Binwrap Patch
> +
> +Some node packages might use [binwrap](https://github.com/avh4/binwrap) typically for installing
> +[elmi-to-json](https://github.com/stoeffel/elmi-to-json). Binwrap is not compatible with nix.
> +To overcome issues with those packages apply [patch-binwrap.nix](patch-binwrap.nix) which essentially does 2 things.
> +
> +1. It replaces binwrap scripts with noop shell scripts
> +2. It uses nix for installing the binaries to expected location in `node_modeules`

It's not just about getting this merged but about getting in merged in the best possible state. Every :eyes: on this can help it.

thanks for spotting this!
