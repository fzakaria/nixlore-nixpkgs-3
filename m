From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CLIHelpers: init at 1.8
Date: Mon, 06 Jul 2020 17:06:18 +0000
Message-ID: <84831.rc450362532@nixpkgs.nixlore.dev>
In-Reply-To: <84831.patch.612bb9c79656@nixpkgs.nixlore.dev>
References: <84831@nixpkgs.nixlore.dev> <84831.patch.612bb9c79656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84831#discussion_r450362532
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -2754,6 +2754,22 @@ let
> [...]
>    };
>  
> +  CLIHelpers = buildPerlPackage {
> +    pname = "CLI-Helpers";
> +    version = "1.6";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/B/BL/BLHOTSKY/CLI-Helpers-1.6.tar.gz";
> +      sha256 = "5f2e107c435220e714dae35d5e7d15ca9a51fac5ceb9fb28c84dee1770955ee2";

```suggestion
      sha256 = "1hgiynpy7q4gbx1d9pwnzdzil36k13vjxhscalj710ikcddvjz92";
```
