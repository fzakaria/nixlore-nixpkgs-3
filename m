From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Thu, 22 Oct 2026 20:43:02 +0000
Message-ID: <576829.rc4353320019@nixpkgs.nixlore.dev>
In-Reply-To: <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev> <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r4353320019
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022204302.q3tRVtr5rMcKkjBCbC_xQ8s6VmUChXkI-_HC_d2LUmM@z>

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -344,7 +344,7 @@ To install it into our environment, you can just run `nix-env -iA nixpkgs.myPack
>  
>  ### Getting documentation {#sec-getting-documentation}
>  
> -After building that new environment, look through `~/.nix-profile` to make sure everything is there that we wanted. Discerning readers will note that some files are missing. Look inside `~/.nix-profile/share/man/man1/` to verify this. There are no man pages for any of the Nix tools! This is because some packages like Nix have multiple outputs for things like documentation (see section 4). Let's make Nix install those as well.
> +After building that new environment, look through `~/.nix-profile` to make sure everything is there that we wanted. Some files are missing. Look inside `~/.nix-profile/share/man/man1/` to verify this: there are no man pages for any of the Nix tools. This is because some packages like Nix have multiple outputs for things like documentation (see [Multiple-output packages](#chap-multiple-output)). Install those as well:

```suggestion
After building that new environment, the results will be in `~/.nix-profile`. However, some files will be missing — `~/.nix-profile/share/man/man1/` won't have man pages for any of the Nix tools. This is because some packages like Nix have multiple outputs for things like documentation (see [Multiple-output packages](#chap-multiple-output)). Install those as well:
```
