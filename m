From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ABC verifier library in addition to the executable.
Date: Sun, 20 Aug 2017 21:14:52 +0000
Message-ID: <27198.rc134126584@nixpkgs.nixlore.dev>
In-Reply-To: <27198.rc128893045@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev> <27198.rc128893045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198#discussion_r134126584
X-GitHub-Login: joachifm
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

@kwquick that's about the extent of it, if you're still up for it please consider adding yourself as the maintainer.
