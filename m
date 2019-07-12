From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:51:12 +0000
Message-ID: <63545.rc302810307@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302810307
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, buildPythonPackage
> +, hiredis, async-timeout
> +}:
> +buildPythonPackage rec {
> +
> +  pname = "aioredis";
> +  version = "1.2.0";
> +

```suggestion

  disabled = isPy27;

```
