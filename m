From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/idris: Fix install instructions
Date: Sat, 15 Jun 2019 16:24:53 +0000
Message-ID: <63163.rc294052348@nixpkgs.nixlore.dev>
In-Reply-To: <63163.rc294050728@nixpkgs.nixlore.dev>
References: <63163@nixpkgs.nixlore.dev> <63163.rc294050728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63163#discussion_r294052348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
> @@ -11,10 +11,21 @@ $ # On non-NixOS
> [...]
> +
> +And then:
> +
> +```
> +$ # On NixOS
> +$ nix-env -iA nixos.idris
> +$ # On non-NixOS
> +$ nix-env -iA nixpkgs.idris

Ah wow how did I miss that, yes, but with `myIdris` because that's the attribute name
