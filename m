From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libbitcoin: 2.11.0 -> 3.4.0
Date: Thu, 21 Dec 2017 01:04:01 +0000
Message-ID: <32904.rc158175294@nixpkgs.nixlore.dev>
In-Reply-To: <32904.rc158162363@nixpkgs.nixlore.dev>
References: <32904@nixpkgs.nixlore.dev> <32904.rc158162363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32904#discussion_r158175294
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin-protocol.nix b/pkgs/tools/misc/libbitcoin/libbitcoin-protocol.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1wrlzani3wdjkmxqwjh30i8lg3clrzwcx2di7c9sdpnsbda985gb";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = [ libbitcoin secp256k1 ];
> +  propagatedBuildInputs = [ zeromq ];

Please keep it as is.
