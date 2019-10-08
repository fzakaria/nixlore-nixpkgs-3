From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add missing descriptions
Date: Tue, 08 Oct 2019 18:13:54 +0000
Message-ID: <70771.rc332658657@nixpkgs.nixlore.dev>
In-Reply-To: <70771.patch.854c969b57f8@nixpkgs.nixlore.dev>
References: <70771@nixpkgs.nixlore.dev> <70771.patch.854c969b57f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70771#discussion_r332658657
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gawp/default.nix b/pkgs/tools/misc/gawp/default.nix
> @@ -16,4 +16,9 @@ buildGoPackage rec {
>    };
>  
>    goDeps = ./deps.nix;
> +
> +  meta = {
> +    homepage = https://github.com/martingallagher/gawp;
> +    description = "A simple, configurable, file watching, job execution tool";

```suggestion
    description = "A simple, configurable, file watching, job execution tool";
    license = stdenv.lib.licenses.asl20;
```
