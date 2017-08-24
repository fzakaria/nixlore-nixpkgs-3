From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add matrix-python-sdk (pypi: matrix-client)
Date: Thu, 24 Aug 2017 17:21:07 +0000
Message-ID: <28538.rc135077211@nixpkgs.nixlore.dev>
In-Reply-To: <28538.rc135059793@nixpkgs.nixlore.dev>
References: <28538@nixpkgs.nixlore.dev> <28538.rc135059793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28538#discussion_r135077211
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-client/default.nix b/pkgs/development/python-modules/matrix-client/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15kx5px26hwr0sxpyjk4w61fjnabg1b57hwys1nyarc0jx4qjhiq";
> +  };
> +
> +  buildInputs = with pythonPackages; [ requests ];

yup, fixed
