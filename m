From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.FileMap and dep
Date: Mon, 04 May 2020 11:49:19 +0000
Message-ID: <84600.rc419379216@nixpkgs.nixlore.dev>
In-Reply-To: <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
References: <84600@nixpkgs.nixlore.dev> <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84600#discussion_r419379216
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14819,6 +14834,19 @@ let
>      };
>    };
>  
> +  PerlIOLayers = buildPerlModule rec {
> +    pname = "PerlIO-Layers";
> +    version = "0.011";

```suggestion
    version = "0.012";
```
