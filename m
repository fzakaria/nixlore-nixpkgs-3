From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Mon, 20 Mar 2017 17:24:56 +0000
Message-ID: <23510.rc106963293@nixpkgs.nixlore.dev>
In-Reply-To: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r106963293
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -0,0 +1,91 @@
> [...]
> +    $ nix-shell -p nixos.rustChannels.stable.rust
> +
> +To install the beta or nightly channel, "stable" should be substituted by
> +"nightly" and "beta", or
> +use the function provided by this overlay to pull a version based on a
> +build date.
> +
> +The overlay automatically update itself as it uses the same source as

update -> updates
