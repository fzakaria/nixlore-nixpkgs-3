From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptPBKDF2: init at 0.161520
Date: Thu, 03 Oct 2019 17:40:30 +0000
Message-ID: <70342.rc331165499@nixpkgs.nixlore.dev>
In-Reply-To: <70342.patch.9a87bf8c1051@nixpkgs.nixlore.dev>
References: <70342@nixpkgs.nixlore.dev> <70342.patch.9a87bf8c1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70342#discussion_r331165499
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3477,6 +3477,23 @@ let
> [...]
> +    pname = "Crypt-PBKDF2";
> +    version = "0.161520";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/A/AR/ARODLAND/Crypt-PBKDF2-0.161520.tar.gz";
> +      sha256 = "97dfa79a309a086e184a4e61047f8a10ffb3db051025e7d222a25f19130ba417";
> +    };
> +    buildInputs = [ TestFatal ];
> +    propagatedBuildInputs = [ DigestHMAC DigestSHA3 ModuleRuntime Moo TryTiny TypeTiny namespaceautoclean strictures ];

Fixed.
