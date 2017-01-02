From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: bootstrap cmake and python on darwin
Date: Mon, 02 Jan 2017 21:43:57 +0000
Message-ID: <21596.rc94347096@nixpkgs.nixlore.dev>
In-Reply-To: <21596.patch.538d1b688afb@nixpkgs.nixlore.dev>
References: <21596@nixpkgs.nixlore.dev> <21596.patch.538d1b688afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21596#discussion_r94347096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/boot.nix b/pkgs/development/interpreters/python/cpython/2.7/boot.nix
> @@ -0,0 +1,94 @@
> [...]
> +      introspection capabilities; intuitive object orientation; natural
> +      expression of procedural code; full modularity, supporting
> +      hierarchical packages; exception-based error handling; and very
> +      high level dynamic data types.
> +    '';
> +    license = stdenv.lib.licenses.psfl;
> +    platforms = stdenv.lib.platforms.all;
> +    maintainers = with stdenv.lib.maintainers; [ lnl7 chaoflow domenkozar ];

I suppose you or darwin maintainers are going to maintain this expression?
