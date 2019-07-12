From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:43:11 +0000
Message-ID: <63545.rc302809045@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.cf23e73df7b2@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.cf23e73df7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302809045
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  # Checks are designed to be run by module's authors not users. Requires
> +  # extensive setup of django server.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://github.com/maraujop/django-crispy-forms";

```suggestion
    homepage = "https://github.com/maraujop/django-crispy-forms";
```
