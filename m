From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] init: holochain-go at 0.1.0-alpha
Date: Thu, 28 Jun 2018 22:39:15 +0000
Message-ID: <42725.rc199008243@nixpkgs.nixlore.dev>
In-Reply-To: <42725.rc198980444@nixpkgs.nixlore.dev>
References: <42725@nixpkgs.nixlore.dev> <42725.rc198980444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42725#discussion_r199008243
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    inherit rev;
> +    url = "https://github.com/holochain/holochain-proto";
> +    sha256 = "19l29jnr63ximmyn4i4llv2mdwh306c2mpzmx2anj9z12wjpach0";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

Done
