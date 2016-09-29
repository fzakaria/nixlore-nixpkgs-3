From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 16.0.0 -> 16.1.0
Date: Thu, 29 Sep 2016 14:12:15 +0000
Message-ID: <18836.rc81145363@nixpkgs.nixlore.dev>
In-Reply-To: <18836.rc81075497@nixpkgs.nixlore.dev>
References: <18836@nixpkgs.nixlore.dev> <18836.rc81075497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18836#discussion_r81145363
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20231,16 +20231,13 @@ in modules // {
> [...]
>        url = "mirror://pypi/p/pyOpenSSL/pyOpenSSL-${version}.tar.gz";
> -      sha256 = "0zfijaxlq4vgi6jz0d4i5xq9ygqnyps6br7lmigjhqnh8gp10g9n";
> +      sha256 = "88f7ada2a71daf2c78a4f139b19d57551b4c8be01f53a1cb5c86c2f3bf01355f";
>      };
>  
> -    # 12 tests failing, 26 error out
> -    doCheck = false;
> -

See below
