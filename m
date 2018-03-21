From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easystroke: init at 0.6.0-9-gf7c1614
Date: Wed, 21 Mar 2018 05:45:04 +0000
Message-ID: <37353.rc175988426@nixpkgs.nixlore.dev>
In-Reply-To: <37353.patch.720d8a488f0e@nixpkgs.nixlore.dev>
References: <37353@nixpkgs.nixlore.dev> <37353.patch.720d8a488f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37353#discussion_r175988426
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "thjaeger";
> +    repo = "easystroke";
> +    rev = "f7c1614004e9c518bd4f6f4b3a2ddaf23911a5ef";
> +    sha256 = "0map8zbnq993gchgw97blf085cbslry2sa3z4ambdcwbl0r9rd6x";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig gcc7 wrapGAppsHook help2man ];
> +  buildInputs = [ boost dbus_glib gnome3.gtkmm xorg.libXtst xorg.inputproto

Can you fix the indention & order here?

Sorting dependencies alphabetically and having a common indention level across all list elements is what most people seem to do. Unfortunately, there is no style guide (yet).
