From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: init at 0.3.0
Date: Wed, 24 Jul 2019 19:33:23 +0000
Message-ID: <64245.rc306984975@nixpkgs.nixlore.dev>
In-Reply-To: <64245.rc306159603@nixpkgs.nixlore.dev>
References: <64245@nixpkgs.nixlore.dev> <64245.rc306159603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64245#discussion_r306984975
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "0n6na6xq4bvs9hc7vc86qqmlrkv824qdmja27b21l2wz3l77r4jb";
> +  };
> +
> +  cargoSha256 = "00fgzh1s63rr1vs3ahra604m81fc4imx3s09brw2y0n46syhwypi";
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ openssl libiconv curl ]

yes indeed. Sorry I just wanted to push it from mac so I can refactor it on my linux machine.
