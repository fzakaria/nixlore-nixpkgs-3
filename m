From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/python: add pytest-bdd module.
Date: Sat, 02 Nov 2019 01:26:43 +0000
Message-ID: <72495.rc341793599@nixpkgs.nixlore.dev>
In-Reply-To: <72495.rc341779803@nixpkgs.nixlore.dev>
References: <72495@nixpkgs.nixlore.dev> <72495.rc341779803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72495#discussion_r341793599
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1v5dazwmsz2rvhbwg1i4y9qnn0ch1yzflca9c7n93sq2f2603xiy";
> +  };
> +
> +  propagatedBuildInputs = [ glob2 Mako parse parse-type py pytest six ];
> +
> +  # Tests require extra dependencies
> +  doCheck = false;

I'm a co-owner of the nixpkgs python packages, only done a few hundred
