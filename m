From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Thu, 27 Feb 2020 23:44:24 +0000
Message-ID: <81217.rc385434567@nixpkgs.nixlore.dev>
In-Reply-To: <81217.patch.8653b7ab87e2@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.patch.8653b7ab87e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385434567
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

I think it's fine here to have it in one line. But I don't feel strongly about it
```suggestion
    maintainers = with maintainers; [ kiwi teh ];
```
