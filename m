From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CDB_File: init at 0.99
Date: Mon, 11 Nov 2019 11:47:25 +0000
Message-ID: <73207.rc344674788@nixpkgs.nixlore.dev>
In-Reply-To: <73207.rc344649154@nixpkgs.nixlore.dev>
References: <73207@nixpkgs.nixlore.dev> <73207.rc344649154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73207#discussion_r344674788
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1948,6 +1948,20 @@ let
> [...]
> +    pname = "CDB_File";
> +    version = "0.99";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/T/TO/TODDR/CDB_File-0.99.tar.gz";
> +      sha256 = "1c32b30131871e8a7b23f47d8f65d9cdeb87069fa4c221781a03416496f91f16";
> +    };
> +    meta = {
> +      homepage = http://wiki.github.com/toddr/CDB_File;

I did not notice that, nice catch!
