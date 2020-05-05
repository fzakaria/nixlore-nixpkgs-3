From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 20:18:26 +0000
Message-ID: <76653.rc420380579@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420380579
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,85 @@
> [...]
> +```
> +name: my-library
> +include: .
> +depends: standard-library
> +```
> +- Create the file `~/.agda/defaults` and add any libraries you want to use by default.
> +
> +More information can be found [here](https://agda.readthedocs.io/en/v2.6.0.1/tools/package-system.html).

```suggestion
More information can be found in the [official Agda documentation on library management](https://agda.readthedocs.io/en/v2.6.0.1/tools/package-system.html).
```
