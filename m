From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-flip: 1.1.0.post1 -> 1.2.2
Date: Thu, 16 Jan 2020 06:49:47 +0000
Message-ID: <77788.rc367255419@nixpkgs.nixlore.dev>
In-Reply-To: <77788.patch.2ac399c314d3@nixpkgs.nixlore.dev>
References: <77788@nixpkgs.nixlore.dev> <77788.patch.2ac399c314d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77788#discussion_r367255419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-flip/default.nix b/pkgs/development/python-modules/cfn-flip/default.nix
> @@ -1,25 +1,39 @@
> [...]
> +    click
> +    pyyaml
> +    six
> +  ];
>  
> -  # No tests in Pypi
> +  # No tests in PyPi
>    doCheck = false;

it would be preferable to checkout from github to get some unittests. Want to ensure that the package is still usable under normal circumstances
