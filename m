From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 12:02:58 +0000
Message-ID: <39968.rc186061571@nixpkgs.nixlore.dev>
In-Reply-To: <39968.patch.cf09900bbcca@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev> <39968.patch.cf09900bbcca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#discussion_r186061571
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xidlehook/default.nix b/pkgs/tools/X11/xidlehook/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "jD91mZM2";
> +    repo = "xidlehook";
> +    rev = version;
> +
> +    sha256 = "0mj02w959h0sr8b2r3l54dqn4j3y88xdr434y3jyfqd371kg0i39";
> +  };
> +
> +  cargoSha256 = "0grx7qcyah6xclkl944a4cg4fvmma7k6qnsakwzanwqcv8snkbzg";

also for this one:
```
directory = "/build/source/vendor"
fixed-output derivation produced path '/nix/store/nsn04g4mflzdjsddz9hc8578jfbspj9y-xidlehook-0.4.5-vendor' with sha256 hash '0a1bl6fnfw6xy71q3b5zij52p9skylj1ivqj8my44bfsid2qfn7d' instead of the expected hash '0grx7qcyah6xclkl944a4cg4fvmma7k6qnsakwzanwqcv8snkbzg'
```
