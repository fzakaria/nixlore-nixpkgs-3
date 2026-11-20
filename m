From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p2poolv2: init at 0.18.0
Date: Fri, 20 Nov 2026 16:19:51 +0000
Message-ID: <586845.rc4644854055@nixpkgs.nixlore.dev>
In-Reply-To: <586845.patch.a3f6e7041084@nixpkgs.nixlore.dev>
References: <586845@nixpkgs.nixlore.dev> <586845.patch.a3f6e7041084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586845#discussion_r4644854055
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120161951.X_WAejQgoELQUD6YLdVymzEaZcbmN1mN_I30EicsFiA@z>

> diff --git a/pkgs/by-name/p2/p2poolv2/package.nix b/pkgs/by-name/p2/p2poolv2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "p2poolv2";
> +  version = "v0.18.0";

The `v` should be removed from the version.
