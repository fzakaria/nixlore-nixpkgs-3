From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sat, 13 Apr 2019 23:06:30 +0000
Message-ID: <59427.rc275135391@nixpkgs.nixlore.dev>
In-Reply-To: <59427.patch.0f206b3e73f7@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.patch.0f206b3e73f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275135391
X-GitHub-Login: worldofpeace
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

Not really related: libimobiledevice has a [.pc](https://github.com/libimobiledevice/libimobiledevice/blob/92c5462adef87b1e577b8557b6b9c64d5a089544/src/libimobiledevice-1.0.pc.in) but it's not in the output
