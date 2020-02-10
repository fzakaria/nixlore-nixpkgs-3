From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Mon, 10 Feb 2020 08:56:47 +0000
Message-ID: <79669.rc376931127@nixpkgs.nixlore.dev>
In-Reply-To: <79669.patch.9c67bf116afb@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev> <79669.patch.9c67bf116afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#discussion_r376931127
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -1,42 +1,53 @@
> [...]
> -    python-olm
>      unpaddedbase64
> -    aiohttp
> +    pycryptodome
> +    python-olm
> +    peewee
>      cachetools
> +    atomicwrites

Re-ordered according to setup.py, thanks!
