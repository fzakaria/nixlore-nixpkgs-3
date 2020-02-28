From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Fri, 28 Feb 2020 00:02:27 +0000
Message-ID: <81217.rc385440190@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc385434567@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc385434567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385440190
X-GitHub-Login: Kiwi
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

I'm in the habit and a fan of lists being on own line I blame @worldofpeace
