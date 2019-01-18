From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-osmosdr: 0.1.4 -> 4d83c60, Added support for Soapysdr
Date: Fri, 18 Jan 2019 09:43:46 +0000
Message-ID: <53646.rc248979926@nixpkgs.nixlore.dev>
In-Reply-To: <53646.patch.63b0e31fd398@nixpkgs.nixlore.dev>
References: <53646@nixpkgs.nixlore.dev> <53646.patch.63b0e31fd398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53646#discussion_r248979926
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/osmosdr.nix b/pkgs/applications/misc/gnuradio/osmosdr.nix
> @@ -1,23 +1,30 @@
> [...]
>  }:
>  
>  assert pythonSupport -> python != null && swig != null;
>  
>  stdenv.mkDerivation rec {
>    name = "gnuradio-osmosdr-${version}";
> -  version = "0.1.4";
> +  version = "2018_08_15";

Can we change that to dashes?
```suggestion
  version = "2018-08-15";
```
