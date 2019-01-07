From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 23:29:39 +0000
Message-ID: <53599.rc245833600@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245833600
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/jsonschema.nix b/pkgs/development/python-modules/poetry/jsonschema.nix
> @@ -0,0 +1,36 @@
> [...]
> +, attrs
> +, pyrsistent
> +, six
> +, functools32
> +, lockfile
> +}:
> +
> +let betterpath = callPackage ./betterpath.nix { };

Don't see this file in the repo, and from reading the comment below you probably mean't to remove this.
