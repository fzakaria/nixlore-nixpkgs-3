From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 01:22:41 +0000
Message-ID: <59427.rc275137411@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135391@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275137411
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

Random comment was labelled accordingly :smile:
