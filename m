From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoliciousPluginMail: init at 1.5
Date: Sat, 19 Oct 2019 02:30:34 +0000
Message-ID: <71150.rc336718694@nixpkgs.nixlore.dev>
In-Reply-To: <71150.patch.4fc18fb52f5d@nixpkgs.nixlore.dev>
References: <71150@nixpkgs.nixlore.dev> <71150.patch.4fc18fb52f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71150#discussion_r336718694
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11444,6 +11460,23 @@ let
> [...]
> +  MojoliciousPluginMail = buildPerlPackage {
> +    pname = "Mojolicious-Plugin-Mail";
> +    version = "1.5";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/S/SH/SHARIFULN/Mojolicious-Plugin-Mail-1.5.tar.gz";
> +      sha256 = "56f0d341ebc3a7acf3919f5add43e98216ea1285aa0d87e7fb00c02bb0eff146";
> +    };
> +    buildInputs = [ ModuleBuild ];

Fixed
