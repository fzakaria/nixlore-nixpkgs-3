From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 19:20:14 +0000
Message-ID: <85955.rc415380920@nixpkgs.nixlore.dev>
In-Reply-To: <85955.rc415376570@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.rc415376570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415380920
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    intltool
> +    python3Packages.distutils_extra
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [

`mate.mate-session-manager`?
It doesn't crash on my system, I use i3wm.
