From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tewisay: init at git-2017-04-14
Date: Fri, 05 Jan 2018 20:30:52 +0000
Message-ID: <33457.rc159973036@nixpkgs.nixlore.dev>
In-Reply-To: <33457.rc159882837@nixpkgs.nixlore.dev>
References: <33457@nixpkgs.nixlore.dev> <33457.rc159882837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33457#discussion_r159973036
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-runewidth/default.nix b/pkgs/development/tools/go-runewidth/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0dxlrzn570xl7gb11hjy1v4p3gw3r41yvqhrffgw95ha3q9p50cg";
> +  };
> +
> +  meta = {
> +    description = "Provides functions to get fixed width of the character or string";
> +    homepage = https://github.com/mattn/go-runewidth;
> +    platforms = stdenv.lib.platforms.all;
> +    maintainers = [ stdenv.lib.maintainers.rob ];

I wasn't sure if I could change that. Do I have to add my name to stdenv.lib.maintainers or can I just add it there?

Edit: Got it, was easier than I thought.
