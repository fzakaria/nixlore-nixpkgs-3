From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.FileMap and dep
Date: Mon, 06 Jul 2020 17:14:48 +0000
Message-ID: <84600.rc450366883@nixpkgs.nixlore.dev>
In-Reply-To: <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
References: <84600@nixpkgs.nixlore.dev> <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84600#discussion_r450366883
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7205,6 +7205,21 @@ let
> [...]
>    };
>  
> +  FileMap = buildPerlModule rec {
> +    pname = "File-Map";
> +    version = "0.66";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEONT/${pname}-${version}.tar.gz";
> +      sha256 = "e73baecb5c0de715d24df68d56f74907977b77c951f8cc7e944ccb433620a589";

```suggestion
      sha256 = "1hpv4aprgypjxjx1kzbjnf6r29a98rw7mndlinixzk62vyz5sy0j";
```
