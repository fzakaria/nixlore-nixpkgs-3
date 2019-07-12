From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:35:48 +0000
Message-ID: <63545.rc302807987@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302807987
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # Tests rely on the presence of a redis server.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://github.com/django/channels_redis";
> +    license = licenses.mit;
> +    description = "asyncio (PEP 3156) Redis client library.";

```suggestion
    description = "asyncio (PEP 3156) Redis client library";
```
