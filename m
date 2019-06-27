From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 27 Jun 2019 19:34:03 +0000
Message-ID: <63545.rc298336416@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc298306892@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc298306892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r298336416
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "84d62be729beb87118cf126c20b0e3f52d7a42bb7373dc5bcdd874f26f1f251a";
> +  };
> +
> +  propagatedBuildInputs = [
> +    hiredis
> +    async-timeout
> +  ];
> +

I got that added. Thanks for the tip.
