From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.FileMap and dep
Date: Mon, 04 May 2020 11:49:40 +0000
Message-ID: <84600.rc419379409@nixpkgs.nixlore.dev>
In-Reply-To: <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
References: <84600@nixpkgs.nixlore.dev> <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84600#discussion_r419379409
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14819,6 +14834,19 @@ let
> [...]
>    };
>  
> +  PerlIOLayers = buildPerlModule rec {
> +    pname = "PerlIO-Layers";
> +    version = "0.011";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEONT/${pname}-${version}.tar.gz";
> +      sha256 = "1d77e164aa5d5d24699a5479a423abdc1b07973fbe5a22d304fef2c560254b42";

```suggestion
      sha256 = "1psaq3kwlk7g9rxvgsacfjk2mh6cscqf4xl7ggfkzfrnz91aabal";
```
