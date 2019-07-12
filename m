From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:36:11 +0000
Message-ID: <63545.rc302808045@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.e2c79ad7ccb1@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.e2c79ad7ccb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302808045
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  checkPhase = "${python.interpreter} runtests.py";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/carltongibson/django-filter/tree/master";
> +    license = licenses.bsdOriginal;
> +    description = "Django-filter is a reusable Django application for allowing users to filter querysets dynamically.";

```suggestion
    description = "Reusable Django application for allowing users to filter querysets dynamically";
```
