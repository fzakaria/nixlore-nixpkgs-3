From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PDL and dep
Date: Sun, 12 Apr 2020 01:25:31 +0000
Message-ID: <85013.rc407131086@nixpkgs.nixlore.dev>
In-Reply-To: <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
References: <85013@nixpkgs.nixlore.dev> <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85013#discussion_r407131086
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14747,6 +14762,52 @@ let
> [...]
> +    buildInputs = [ DevelChecklib TestDeep TestException TestWarn ] ++
> +                  (with pkgs; [ gsl freeglut xorg.libXmu xorg.libXi ]);
> +
> +    propagatedBuildInputs = [
> +      AstroFITSHeader
> +      ConvertUU
> +      ExtUtilsF77
> +      FileMap

```
undefined variable 'FileMap' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-1/pkgs/top-level/perl-packages.nix:14838:7
```
