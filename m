From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Fri, 28 Feb 2020 08:49:39 +0000
Message-ID: <80444.rc385572258@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc381677258@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc381677258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r385572258
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    matplotlib
> +    numpy
> +    pandas
> +    ujson
> +    xarray
> +  ];
> +
> +  patches = [ ./remove-unused-dependency.patch ];

included `doCheck = false;` in [`5ccb2e15`](https://github.com/NixOS/nixpkgs/compare/e93faf67a877f2baa56dc1dfc532393d1002ad54..5ccb2e150d854791167e5a6e560017327821c1dc)
