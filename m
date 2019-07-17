From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] docs: update docs for postgresql plugins
Date: Wed, 17 Jul 2019 03:48:24 +0000
Message-ID: <64899.rc304209946@nixpkgs.nixlore.dev>
In-Reply-To: <64899.patch.b137fc5ceb26@nixpkgs.nixlore.dev>
References: <64899@nixpkgs.nixlore.dev> <64899.patch.b137fc5ceb26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64899#discussion_r304209946
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -195,17 +179,11 @@ in
> [...]
> +        example = literalExample "with pkgs.postgresql_11.pkgs; [ postgis pg_repack ]";
>          description = ''
> -          When this list contains elements a new store path is created.
> -          PostgreSQL and the elements are symlinked into it. Then pg_config,
> -          postgres and pg_ctl are copied to make them use the new
> -          $out/lib directory as pkglibdir. This makes it possible to use postgis
> -          without patching the .sql files which reference $libdir/postgis-1.5.
> +          List of Postgresql plugins. Postgresql version for each plugin should

```suggestion
          List of PostgreSQL plugins. PostgreSQL version for each plugin should
```
