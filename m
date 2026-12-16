From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Wed, 16 Dec 2026 21:56:28 +0000
Message-ID: <594930.rc4953841625@nixpkgs.nixlore.dev>
In-Reply-To: <594930.rc4746405430@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.rc4746405430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4953841625
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216215628.es7NWXTNWoBqofZQzbdOaTWST0K0amNuPOz1lQZUBg0@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
>      ghome-foyer-api
>      gpsoauth
>      grpcio
>      requests
> -    simplejson
>      zeroconf

done
