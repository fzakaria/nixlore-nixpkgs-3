From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 23:42:26 +0000
Message-ID: <31574.rc151285431@nixpkgs.nixlore.dev>
In-Reply-To: <31574.rc151239554@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.rc151239554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151285431
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    url = "mirror://pypi/C/ConfigArgParse/ConfigArgParse-${version}.tar.gz";
> +    sha256 = "0fgkiqh6r3rbkdq3k8c48m85g52k96686rw3a6jg4lcncrkpvk98";
> +  };
> +
> +  # no tests in tarball
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

As this package didn't have any maintainer before, I added myself and also a short description from the repo and the license.
