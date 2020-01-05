From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ihatemoney: init at 4.1 plus module and test
Date: Sun, 05 Jan 2020 01:05:21 +0000
Message-ID: <68973.rc363063276@nixpkgs.nixlore.dev>
In-Reply-To: <68973.patch.665fee312a03@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev> <68973.patch.665fee312a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973#discussion_r363063276
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ihatemoney.nix b/nixos/tests/ihatemoney.nix
> @@ -0,0 +1,49 @@
> [...]
> +      enable = true;
> +      enablePublicProjectCreation = true;
> +      inherit backend;
> +      uwsgiConfig = {
> +        http = ":8000";
> +        };
> +        };
> +        boot.cleanTmpDir = true;

Wanted to go ahead and merge, but there's just this remaining place with wrong indentation -- the below are just nits seen while re-reading through :)
