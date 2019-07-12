From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:36:31 +0000
Message-ID: <63545.rc302808096@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.301df7db2d0e@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.301df7db2d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302808096
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiredis/default.nix b/pkgs/development/python-modules/hiredis/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +  
> +  checkPhase = "${python.interpreter} test.py";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://github.com/redis/hiredis-py";
> +    license = licenses.bsdOriginal;
> +    description = "Python extension that wraps protocol parsing code in hiredis. It primarily speeds up parsing of multi bulk replies.";

This is too long and shouldn't have a period.
