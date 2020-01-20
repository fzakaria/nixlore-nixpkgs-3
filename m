From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Mon, 20 Jan 2020 18:18:42 +0000
Message-ID: <78051.rc368677796@nixpkgs.nixlore.dev>
In-Reply-To: <78051.rc368332142@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.rc368332142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368677796
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    wrapGAppsHook
> +    pkgconfig
> +    gnome3.gnome-common
> +    glib
> +    gnome-doc-utils
> +    intltool
> +    gtk3
> +    # at-spi2 needs dbus to be recognized by pkg-config

Opened a PR: https://github.com/NixOS/nixpkgs/pull/78120
