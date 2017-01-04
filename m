From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] mitmproxy: 0.17.1 -> 1.0.2
Date: Wed, 04 Jan 2017 08:49:43 +0000
Message-ID: <21639.rc94546254@nixpkgs.nixlore.dev>
In-Reply-To: <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
References: <21639@nixpkgs.nixlore.dev> <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21639#discussion_r94546254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22908,16 +22964,34 @@ in {
> [...]
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/r/ruamel.yaml/${name}.tar.gz";
> -      sha256 = "0r9mn5lm9dcxpy0wpn18cp7i5hkvjvknv3dxg8d9ca6km39m4asn";
> +      sha256 = "1vca2552k0kmhr9msg1bbfdvp3p9im17x1a6npaw221vlgg15z7h";
>      };
>  
> -    propagatedBuildInputs = with self; [ ruamel_base ruamel_ordereddict ];
> +    doCheck = false;

reason
