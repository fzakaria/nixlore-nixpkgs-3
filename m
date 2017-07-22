From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ABC verifier library in addition to the executable.
Date: Sat, 22 Jul 2017 08:53:46 +0000
Message-ID: <27198.rc128893045@nixpkgs.nixlore.dev>
In-Reply-To: <27198.patch.07b2f752ebf8@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev> <27198.patch.07b2f752ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198#discussion_r128893045
X-GitHub-Login: Mic92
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

Do you want to maintain this package instead?
