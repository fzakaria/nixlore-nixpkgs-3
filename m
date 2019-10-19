From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoliciousPluginOpenAPI: init at 2.17
Date: Sat, 19 Oct 2019 15:23:20 +0000
Message-ID: <71377.rc336741521@nixpkgs.nixlore.dev>
In-Reply-To: <71377.patch.f82d733d7712@nixpkgs.nixlore.dev>
References: <71377@nixpkgs.nixlore.dev> <71377.patch.f82d733d7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71377#discussion_r336741521
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11444,6 +11444,22 @@ let
> [...]
> +  MojoliciousPluginOpenAPI = buildPerlPackage {
> +    pname = "Mojolicious-Plugin-OpenAPI";
> +    version = "2.17";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-OpenAPI-2.17.tar.gz";
> +      sha256 = "c20f8b07fb8582fdbf0b540f4cfc5fe95f262743522a160526024342a7f0a1f0";
> +    };
> +    propagatedBuildInputs = [ JSONValidator Mojolicious ];

Thx. Fixed.
