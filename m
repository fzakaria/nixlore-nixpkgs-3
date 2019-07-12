From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:45:22 +0000
Message-ID: <63545.rc302809394@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.e2c79ad7ccb1@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.e2c79ad7ccb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302809394
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1307,6 +1311,8 @@ in {
>  
>    channels = callPackage ../development/python-modules/channels {};
>  
> +  channels_redis = callPackage ../development/python-modules/channels_redis { };

Please rename this attribute to `channel-redis` and the directory.
