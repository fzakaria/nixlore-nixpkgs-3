From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Fri, 28 Feb 2020 00:53:28 +0000
Message-ID: <81217.rc385454715@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc385434567@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc385434567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385454715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,44 @@
> [...]
>      description = "digitalocean.com API to manage Droplets and Images";
>      homepage = https://pypi.python.org/pypi/python-digitalocean;
>      license = licenses.lgpl3;
> -    maintainers = with maintainers; [ teh ];
> +    maintainers = with maintainers; [
> +      kiwi
> +      teh
> +    ];

I don't feel strongly about this, you're a maintainer, I'll defer to your preference :)
