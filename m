From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 04:18:45 +0000
Message-ID: <43502.rc202505372@nixpkgs.nixlore.dev>
In-Reply-To: <43502.rc202504000@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.rc202504000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202505372
X-GitHub-Login: kalbasit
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

@adisbladis done, PTAL.
