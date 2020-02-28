From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Fri, 28 Feb 2020 00:03:34 +0000
Message-ID: <81217.rc385440484@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc385434615@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc385434615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385440484
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,44 @@
> [...]
> +  checkPhase = ''
> +    cd digitalocean
> +    python -m pytest
> +  '';
>  
>    meta = with stdenv.lib; {
>      description = "digitalocean.com API to manage Droplets and Images";
>      homepage = https://pypi.python.org/pypi/python-digitalocean;

I, too, am a fan of quoted urls and usually change it. I missed this one... thank you
