From: "kwquick" <kwquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ABC verifier library in addition to the executable.
Date: Sun, 23 Jul 2017 03:09:59 +0000
Message-ID: <27198.rc128909164@nixpkgs.nixlore.dev>
In-Reply-To: <27198.rc128893045@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev> <27198.rc128893045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198#discussion_r128909164
X-GitHub-Login: kwquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
> @@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
>      homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
>      license     = stdenv.lib.licenses.mit;
>      platforms   = stdenv.lib.platforms.unix;
> -    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
> +    maintainers = [ ];

I'm not completely sure of the implications or criteria for package maintenance or the qualification process for maintainers, but I'm tentatively willing to under the assumption that it mostly involves keeping the package up to date and responding to nix-build-related issues for the package.
