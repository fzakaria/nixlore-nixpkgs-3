From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 02:57:44 +0000
Message-ID: <43502.rc202504000@nixpkgs.nixlore.dev>
In-Reply-To: <43502.patch.c32cea47624b@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.patch.c32cea47624b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202504000
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3718,7 +3720,7 @@ with pkgs;
>    lzip = callPackage ../tools/compression/lzip { };
>  
>    luxcorerender = callPackage ../tools/graphics/luxcorerender { };
> -  
> +

While I hate trailing whitespace could you remove these changes from this PR?
