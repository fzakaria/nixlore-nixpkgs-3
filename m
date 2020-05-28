From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLRPCLite: init at 0.717
Date: Thu, 28 May 2020 11:58:48 +0000
Message-ID: <86780.rc431781619@nixpkgs.nixlore.dev>
In-Reply-To: <86780.rc431289900@nixpkgs.nixlore.dev>
References: <86780@nixpkgs.nixlore.dev> <86780.rc431289900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86780#discussion_r431781619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21202,6 +21202,21 @@ let
> [...]
> +  XMLRPCLite = buildPerlPackage {
> +    pname = "XMLRPC-Lite";
> +    version = "0.717";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PH/PHRED/XMLRPC-Lite-0.717.tar.gz";
> +      sha256 = "0925md6jhzgpsibwgny4my461b2wngm8dhxlcry8pbqzrgrab7rs";
> +    };
> +    doCheck = true;

fixed.
