From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 27 Jun 2019 20:01:10 +0000
Message-ID: <63545.rc298346199@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc298312359@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc298312359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r298346199
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    redis
> +    aioredis
> +    msgpack
> +    channels
> +  ];
> +

Another one bites the dust!

@risicle thank you so much for all of the help!
