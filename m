From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumatools: init at 1.0.34
Date: Sat, 13 Apr 2019 11:15:51 +0000
Message-ID: <58534.rc275114444@nixpkgs.nixlore.dev>
In-Reply-To: <58534.rc274729896@nixpkgs.nixlore.dev>
References: <58534@nixpkgs.nixlore.dev> <58534.rc274729896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58534#discussion_r275114444
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sumatools/default.nix b/pkgs/applications/science/biology/sumatools/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +        sha256 = "0hwkrxzfz7m5wdjvmrhkjg8kis378iaqr5n4nhdhkwwhn8x1jn5a";
> +      };
> +      makeFlags = "PREFIX=$(out)";
> +  };
> +
> +  # Sumatra
> +  sumatra = stdenv.mkDerivation rec {
> +      version = "1.0.34";

@bzizou the text within sumalibs, sumatra, and sumaclust still has 4 spaces of indentation instead of 2.
