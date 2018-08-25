From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sat, 25 Aug 2018 15:12:28 +0000
Message-ID: <45623.rc212800903@nixpkgs.nixlore.dev>
In-Reply-To: <45623.rc212800860@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev> <45623.rc212800860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#discussion_r212800903
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xkbd/default.nix b/pkgs/applications/misc/xkbd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    autoconf
> +    automake
> +    libtool
> +    pkgconfig
> +  ];
> +
> +  preConfigure = ''
> +    aclocal

perharps but i followed the manual... let me keep that for next release.
