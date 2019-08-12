From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:44:01 +0000
Message-ID: <66534.rc313119626@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313113126@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313113126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313119626
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  src = fetchurl {
> +    url    = "https://github.com/flozz/rivalcfg/archive/v${version}.tar.gz";
> +    sha256 = "78bd2ed860ad62b5bcd2fba334d8b9fda04524f7d45dd4f57dc20d9b4124110b";
> +  };
> +
> +  doCheck = false;

does it look fixable? it would be better to have the tests if they can be made to work
