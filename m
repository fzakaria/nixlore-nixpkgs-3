From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 12:39:50 +0000
Message-ID: <605737.rc5017237878@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014620643@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014620643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5017237878
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222123950.mgoQQ6ThICLptQrc7HGELC2M0amOfSkEsSGt0d_oye8@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;
> +
> +  nativeCheckInputs = [
> +    cacert
> +    gitMinimal
> +    writableTmpDirAsHomeHook
> +  ];

I agree, I'll skip these two tests.
