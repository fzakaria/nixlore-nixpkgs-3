From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sat, 07 Sep 2019 14:04:05 +0000
Message-ID: <53416.rc321970285@nixpkgs.nixlore.dev>
In-Reply-To: <53416.patch.c1f2d3dd872f@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.patch.c1f2d3dd872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r321970285
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    };
> +  };
> +in stdenv.mkDerivation {
> +  name = "funkwhale";
> +  version = "${release}";
> +  src = srcs.api;
> +  buildInputs = [ unzip ];
> +  propagatedBuildInputs = [ ];

empty so remove
