From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Sun, 26 Aug 2018 11:00:02 +0000
Message-ID: <45642.rc212822038@nixpkgs.nixlore.dev>
In-Reply-To: <45642.patch.df4696cf2d60@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev> <45642.patch.df4696cf2d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#discussion_r212822038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "mandoc-${version}";
> -  version = "1.13.4";
> +  version = "1.14.4";
>  
>    src = fetchurl {
> -    url = "http://mdocml.bsd.lv/snapshots/mdocml-${version}.tar.gz";
> -    sha256 = "1vz0g5nvjbz1ckrg9cn6ivlnb13bcl1r6nc4yzb7300qvfnw2m8a";
> +    url = "http://mandoc.bsd.lv/snapshots/mandoc-${version}.tar.gz";

I get no dns records for this domain and the older version.
