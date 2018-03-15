From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 15 Mar 2018 02:18:50 +0000
Message-ID: <37012.rc174661328@nixpkgs.nixlore.dev>
In-Reply-To: <37012.patch.4f3c212696d5@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.patch.4f3c212696d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r174661328
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3862,7 +3862,7 @@ let self = _self // overrides; _self = with self; {
>        \$(BASEEXT)\$(OBJ_EXT): \$(BASEEXT).xsi
>  
>        \$(BASEEXT).xsi: \$(DBI_DRIVER_XST) $autodir/Driver_xst.h
> -      	\$(PERL) -p -e "s/~DRIVER~/\$(BASEEXT)/g" \$(DBI_DRIVER_XST) > \$(BASEEXT).xsi
> +        \$(PERL) -p -e "s/~DRIVER~/\$(BASEEXT)/g" \$(DBI_DRIVER_XST) > \$(BASEEXT).xsi

unintentional?
