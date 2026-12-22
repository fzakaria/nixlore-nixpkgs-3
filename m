From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 12:44:48 +0000
Message-ID: <605737.rc5017299040@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014544544@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014544544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5017299040
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222124448.-JPtbv2nF0JTgpz5C9625RIKS_3mG_0FVl_wOM9dHTI@z>

> diff --git a/pkgs/by-name/ta/tangled-bobbin/package.nix b/pkgs/by-name/ta/tangled-bobbin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pkg-config
> +    protobuf
> +  ];
> +
> +  buildInputs = [
> +    aws-lc
> +    zstd
> +    # bobbin enables tikv-jemallocator's unprefixed_malloc_on_supported_platforms

Filed here: https://tangled.org/tangled.org/core/issues/5039
