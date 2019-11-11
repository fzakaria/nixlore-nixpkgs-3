From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptECB: init at 2.21
Date: Mon, 11 Nov 2019 13:05:15 +0000
Message-ID: <72214.rc344701591@nixpkgs.nixlore.dev>
In-Reply-To: <72214.patch.cc780aa7f42d@nixpkgs.nixlore.dev>
References: <72214@nixpkgs.nixlore.dev> <72214.patch.cc780aa7f42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72214#discussion_r344701591
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3370,6 +3370,15 @@ let
> [...]
> +  CryptECB = buildPerlPackage {
> +    pname = "Crypt-ECB";
> +    version = "2.21";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/A/AP/APPEL/Crypt-ECB-2.21.tar.gz";
> +      sha256 = "890f8b3040220ea705ee5ca4f9bd23435a1779bc3ffa75533736e6c9c21d1015";
> +    };
> +  };

`meta` is missing
