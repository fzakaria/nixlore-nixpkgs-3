From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: init at 0.4.1
Date: Wed, 08 Feb 2017 09:14:06 +0000
Message-ID: <22512.rc100019702@nixpkgs.nixlore.dev>
In-Reply-To: <22512.patch.70a7fe9d036e@nixpkgs.nixlore.dev>
References: <22512@nixpkgs.nixlore.dev> <22512.patch.70a7fe9d036e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22512#discussion_r100019702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dateutils/default.nix b/pkgs/tools/misc/dateutils/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.4.1";
> +  name = "dateutils-${version}";
> +
> +  src =fetchurl {
> +	  url = "https://bitbucket.org/hroptatyr/dateutils/downloads/${name}.tar.xz";

but here its not
