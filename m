From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Sat, 25 Aug 2018 16:54:58 +0000
Message-ID: <44340.rc212803410@nixpkgs.nixlore.dev>
In-Reply-To: <44340.patch.d5e7d48f5e10@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev> <44340.patch.d5e7d48f5e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#discussion_r212803410
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-aws4auth/default.nix b/pkgs/development/python-modules/requests-aws4auth/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0g52a1pm53aqkc9qb5q1m918c1qy6q47c1qz63p5ilynfbs3m5y9";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.
