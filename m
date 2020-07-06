From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.FileMap and dep
Date: Mon, 06 Jul 2020 17:14:17 +0000
Message-ID: <84600.rc450366596@nixpkgs.nixlore.dev>
In-Reply-To: <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
References: <84600@nixpkgs.nixlore.dev> <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84600#discussion_r450366596
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7205,6 +7205,21 @@ let
>      propagatedBuildInputs = [ HTTPDate ];
>    };
>  
> +  FileMap = buildPerlModule rec {
> +    pname = "File-Map";
> +    version = "0.66";

```suggestion
    version = "0.67";
```
