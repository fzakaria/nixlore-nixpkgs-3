From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Mon, 22 Oct 2018 19:36:12 +0000
Message-ID: <48835.rc227108926@nixpkgs.nixlore.dev>
In-Reply-To: <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev> <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#discussion_r227108926
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +            setuptools
> +            wrapt
> +            numpy>=1.11
> +            mock
> +            xarray
> +          ];
> +
> +  doCheck = false;

Why are tests not being run? If they are not included with the release please specify in a comment.
