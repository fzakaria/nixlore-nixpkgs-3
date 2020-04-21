From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 15:11:40 +0000
Message-ID: <76653.rc412272399@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r412272399
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,81 @@
> [...]
> +Agda can be installed with `agda.Agda`. For example:
> +```
> +$ nix-env -iA agda.Agda
> +```
> +
> +To use agda with libraries, the `withPackages` function can be used. This function either takes:
> ++ A list of packages,
> ++ or a function which returns a list of packages when given the `agda` attribute set.

```suggestion
+ or a function which returns a list of packages when given the `agda` attribute set,
+ or an attribute set containing a list of packages and local home libraries (see below).
```
