From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 12:35:49 +0000
Message-ID: <605737.rc5017183808@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014544544@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014544544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5017183808
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222123549.4rcR0MTSj1fQn1LDcsxfkyw1q7Oq8k4Zn1mXen1oncU@z>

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

So true 😆 I can file a ticket upstream, and for now just keep this, unless they make a release before this PR gets merged.
