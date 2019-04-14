From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 00:42:19 +0000
Message-ID: <59427.rc275136765@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135391@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275136765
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

@worldofpeace I don't quite understand your comment; I put my comment there because other deps specified in https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/README#L20 were somehow not needed to build.
