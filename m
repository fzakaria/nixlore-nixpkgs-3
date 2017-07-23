From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: 1.8 -> 1.9
Date: Sun, 23 Jul 2017 20:04:38 +0000
Message-ID: <27583.rc128928273@nixpkgs.nixlore.dev>
In-Reply-To: <27583.patch.c355fd85ed3b@nixpkgs.nixlore.dev>
References: <27583@nixpkgs.nixlore.dev> <27583.patch.c355fd85ed3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27583#discussion_r128928273
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
> @@ -1,25 +1,24 @@
> [...]
> -  pname = "cryptodev-linux-1.8";
> +  pname = "cryptodev-linux-1.9";
>    name = "${pname}-${kernel.version}";
>  
>    src = fetchurl {
> -    url = "http://download.gna.org/cryptodev-linux/${pname}.tar.gz";
> -    sha256 = "0xhkhcdlds9aiz0hams93dv0zkgcn2abaiagdjlqdck7zglvvyk7";
> +    url = "http://nwl.cc/pub/cryptodev-linux/${pname}.tar.gz";

You *could* use `urls` here, in case the other site comes back online.
