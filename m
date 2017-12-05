From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] init devpi-server at 4.3.1, bump devpi-client
Date: Tue, 05 Dec 2017 11:49:59 +0000
Message-ID: <32335.rc154921839@nixpkgs.nixlore.dev>
In-Reply-To: <32335.rc154916200@nixpkgs.nixlore.dev>
References: <32335@nixpkgs.nixlore.dev> <32335.rc154916200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32335#discussion_r154921839
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -24461,6 +24461,10 @@ EOF
>    parse-type = callPackage ../development/python-modules/parse-type { };
>  
>    ephem = callPackage ../development/python-modules/ephem { };
> +
> +  argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
> +
> +  pytest-timeout = callPackage ../development/python-modules/pytest-timeout { };

I don't like it? Well, we should aim at having ordering. PR's that improve ordering are more than welcome.
