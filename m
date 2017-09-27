From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Wed, 27 Sep 2017 03:53:11 +0000
Message-ID: <29782.rc141239371@nixpkgs.nixlore.dev>
In-Reply-To: <29782.rc141237211@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.rc141237211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r141239371
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14404,6 +14408,21 @@ let self = _self // overrides; _self = with self; {
> [...]
> +      sha256 = "664f313570604624ff9e1fc9b26b6d04e06897b3e4eac83089fc0905a692a2b8";
> +    };
> +    buildInputs = [ ModuleBuild ];
> +    meta = {
> +      homepage = http://www.shlomifish.org/open-source/projects/Text-Format/;
> +      description = "Format text";
> +      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
> +      maintainer = with maintainers; [ bcdarwin ];

perl-packages has stdenv.lib.maintainers in scope
