From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 20:01:35 +0000
Message-ID: <33270.rc159162524@nixpkgs.nixlore.dev>
In-Reply-To: <33270.rc159157016@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.rc159157016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159162524
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix b/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, vala
> +, vte
> +, webkitgtk
> +, wrapGAppsHook
> +, ...}:
> +
> +stdenv.mkDerivation rec {
> +  version = "3.27.2";

I am aware of that. Since the 3.26 release there has been larger restructuring in build system of `gnome-builder`. I didn't want to invest time in tinkering with an older version when the (expected) release is end of February/start of march. That would also line up with NixOS 18.03.

I intend to bump the version to the next stable version as soon as those are available.
