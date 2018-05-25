From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.supervisor: 3.1.4 -> 3.3.4
Date: Fri, 25 May 2018 21:15:58 +0000
Message-ID: <41085.rc191011303@nixpkgs.nixlore.dev>
In-Reply-To: <41085.patch.e264c3412425@nixpkgs.nixlore.dev>
References: <41085@nixpkgs.nixlore.dev> <41085.patch.e264c3412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41085#discussion_r191011303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "3.3.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0wp62z9xprvz2krg02xnbwcnq6pxfq3byd8cxx8c2d8xznih28i1";
> +  };
> +
> +  buildInputs = [ mock ];

`checkInputs`
