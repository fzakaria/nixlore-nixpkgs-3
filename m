From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Documented some fetch functions
Date: Tue, 02 Oct 2018 21:33:40 +0000
Message-ID: <47680.rc222119741@nixpkgs.nixlore.dev>
In-Reply-To: <47680.rc222102766@nixpkgs.nixlore.dev>
References: <47680@nixpkgs.nixlore.dev> <47680.rc222102766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47680#discussion_r222119741
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -168,12 +207,51 @@ with pkgs;
> [...]
> +
> +     Example:
> +        fetchgit {
> +          url = "git://git.ardour.org/ardour/ardour.git";
> +          rev = "ae0dcdc0c5d13483271065c360e378202d20170a";
> +          sha256 = "0mla5lm51ryikc2rrk53max2m7a5ds6i1ai921l2h95wrha45nkr";
> +        };
> +  */

:thumbsup:
