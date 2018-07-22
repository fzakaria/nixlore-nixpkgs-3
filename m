From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: init at 2016-07-05
Date: Sun, 22 Jul 2018 04:19:44 +0000
Message-ID: <43722.rc204227530@nixpkgs.nixlore.dev>
In-Reply-To: <43722.rc203283764@nixpkgs.nixlore.dev>
References: <43722@nixpkgs.nixlore.dev> <43722.rc203283764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43722#discussion_r204227530
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "carsonfarmer";
> +    repo = "fastpair";
> +    rev = "92364962f6b695661f35a117bf11f96584128a8d";
> +    sha256 = "1pv9sxycxdk567s5gs947rhlqngrb9nn9yh4dhdvg1ix1i8dca71";
> +  };
> +
> +  buildInputs = [ pytestrunner ];

It's part of `setup_requires`.
