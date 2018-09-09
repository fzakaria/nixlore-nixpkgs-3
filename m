From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sun, 09 Sep 2018 12:30:25 +0000
Message-ID: <46365.rc216156150@nixpkgs.nixlore.dev>
In-Reply-To: <46365.rc216137664@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.rc216137664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216156150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quilter/default.nix b/pkgs/applications/editors/quilter/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gtk3
> +    gtksourceview
> +    gtkspell3
> +    webkitgtk
> +    gnome3.libgee
> +  ];
> +
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ discount ];

For an example, see https://gitlab.gnome.org/GNOME/tracker-miners/commit/02497b42bab5ff4f2f5a9c956cec0057a2adc7e5
