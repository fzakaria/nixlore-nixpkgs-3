From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] melpa-packages: 2019-10-24
Date: Thu, 07 Nov 2019 00:04:32 +0000
Message-ID: <72177.rc343392064@nixpkgs.nixlore.dev>
In-Reply-To: <72177.rc342920401@nixpkgs.nixlore.dev>
References: <72177@nixpkgs.nixlore.dev> <72177.rc342920401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72177#discussion_r343392064
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json b/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
> @@ -55255,11 +55846,11 @@
> [...]
>     "version": [
> -    20190113,
> -    1050
> +    20191015,
> +    733
>     ],
> -   "commit": "95c64bb5634035630e8c59d10d4a1d1003265743",
> -   "sha256": "0cawb544qylifkvqads307n0nfqg7lvyphqbpbzr2xvr5iyi4901"

The channels advance when Hydra builds a substantial subset of packages. (Because people hate building stuff on their computers. Especially heavy beasts like browsers, libreoffice, etc.) That's why it takes so long.

This fix has already made to `nixos-19.09-small` channel—this is the channel that waits for fewer packages to build, so it usually moves faster.
