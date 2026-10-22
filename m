From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Thu, 22 Oct 2026 20:20:17 +0000
Message-ID: <576829.rc4353106255@nixpkgs.nixlore.dev>
In-Reply-To: <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev> <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r4353106255
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022202017.KSOm_6ADy1DGfEg4Q18yFCQe_gXH57F_Km2N44URaTM@z>

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -616,8 +616,8 @@ python3.withPackages (ps: [ ps.pyramid ])
>  Now, `ps` is set to `python3Packages`, matching the version of the interpreter.
>  
>  As [`python.withPackages`](#python.withpackages-function) uses [`python.buildEnv`](#python.buildenv-function) under the hood, it also
> -supports the `env` attribute. The `shell.nix` file from the previous section can
> -thus be also written like this:
> +supports the `env` attribute. The earlier `shell.nix` file can thus be also

```suggestion
supports the `env` attribute. The earlier `shell.nix` file can thus also be
```
