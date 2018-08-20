From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.NetSFTPForeign: init at 1.89
Date: Mon, 20 Aug 2018 13:32:20 +0000
Message-ID: <45380.rc211262142@nixpkgs.nixlore.dev>
In-Reply-To: <45380.patch.45aa26d92299@nixpkgs.nixlore.dev>
References: <45380@nixpkgs.nixlore.dev> <45380.patch.45aa26d92299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45380#discussion_r211262142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11370,6 +11370,18 @@ let
> [...]
> +    name = "Net-SFTP-Foreign-1.89";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/S/SA/SALVA/${name}.tar.gz";
> +      sha256 = "9bd33e130581c1fc3eb6108eaf9056c1507428cace04a572f7afe816d83b08a7";
> +    };
> +    meta = {
> +      description = "Secure File Transfer Protocol client";
> +      license = stdenv.lib.licenses.unknown;

`unknown` is not a valid value
