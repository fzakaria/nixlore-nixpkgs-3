From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: init at 4.4.0
Date: Tue, 21 Jan 2020 01:27:51 +0000
Message-ID: <78144.rc368776014@nixpkgs.nixlore.dev>
In-Reply-To: <78144.patch.2e2b4d39fc33@nixpkgs.nixlore.dev>
References: <78144@nixpkgs.nixlore.dev> <78144.patch.2e2b4d39fc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78144#discussion_r368776014
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    autoconf-archive
> +    autoreconfHook
> +    wrapGAppsHook
> +    intltool
> +    pkgconfig
> +  ];
> +
> +  meta = with stdenv.lib; {

we need a license meta attribute
https://github.com/linuxmint/cinnamon-settings-daemon/blob/master/COPYING
https://github.com/linuxmint/cinnamon-settings-daemon/blob/master/COPYING

see preambles if any in the respective files.
