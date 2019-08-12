From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Mon, 12 Aug 2019 23:48:58 +0000
Message-ID: <59427.rc313173655@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135391@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r313173655
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pkgconfig
> +
> +    curl
> +    libimobiledevice
> +    libirecovery
> +    libzip
> +    libusbmuxd
> +    # Inhereting other dependencies from `libimobiledevice`

I've also improved the comment.

> Not really related: libimobiledevice has a [.pc](https://github.com/libimobiledevice/libimobiledevice/blob/92c5462adef87b1e577b8557b6b9c64d5a089544/src/libimobiledevice-1.0.pc.in) but it's not in the output

At least on latest `master`, it has a `.pc` file in the output`.
