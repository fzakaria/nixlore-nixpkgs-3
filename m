From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 15:13:34 +0000
Message-ID: <76653.rc412274012@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r412274012
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,81 @@
> [...]
> +depends: standard-library
> +```
> +- Create the file `~/.agda/defaults` and add any libraries you want to use by default.
> +
> +More information can be found [here](https://agda.readthedocs.io/en/v2.6.0.1/tools/package-system.html).
> +
> +## Compiling Agda
> +Agda modules can be compiled with the `--compile` flag. A version of `ghc` with `ieee` is made available to the Agda program via the `--with-compiler` flag. This can be overriden by a different version of `ghc` as follows:

```suggestion
Agda modules can be compiled with the `--compile` flag. A version of `ghc` with `ieee` is made available to the Agda program via the `--with-compiler` flag.
This can be overridden by a different version of `ghc` as follows:
```
