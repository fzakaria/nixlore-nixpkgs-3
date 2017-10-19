From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theft: init at 0.4.3
Date: Thu, 19 Oct 2017 08:27:01 +0000
Message-ID: <30568.rc145630143@nixpkgs.nixlore.dev>
In-Reply-To: <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev> <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568#discussion_r145630143
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "silentbicycle";
> +    repo = "theft";
> +    rev = "v${version}";
> +    sha256 = "1ibh8np12lafnrsrvjbbzlyq45zq654939x0y22vdnc6s8dpbhw4";
> +  };
> +
> +  preConfigure = "patchShebangs ./scripts/mk_bits_lut";
> +  # doCheck = true;

Any particular reason checks are not enabled? Please document that.
