From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 27 Jun 2019 20:22:00 +0000
Message-ID: <63545.rc298353723@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc298313343@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc298313343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r298353723
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.7.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5952bab971110d0b86c278132dae0aa095beee8f723e625c3d3fa28888f1675f";
> +  };
> +
> +  # Checks are designed to be run by module's authors not users. Requires

Yeah it's quite likely it's not feasible to get them going, it was just an offhand remark tbh.
