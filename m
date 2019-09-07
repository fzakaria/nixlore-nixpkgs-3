From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sat, 07 Sep 2019 19:36:47 +0000
Message-ID: <53416.rc321981027@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc321970290@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc321970290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r321981027
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      sha256 = "10qwzlw0labh0072kxcx9jqd1lq637h3jidjad628sx2rk8rvqsy";
> +    };
> +  };
> +in stdenv.mkDerivation {
> +  name = "funkwhale";
> +  version = "${release}";
> +  src = srcs.api;
> +  buildInputs = [ unzip ];

fixed
