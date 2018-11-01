From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 01 Nov 2018 19:29:23 +0000
Message-ID: <48637.rc230168336@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r230168336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/services/contractor/default.nix b/pkgs/desktops/elementary/services/contractor/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pkgconfig
> +    libgee
> +    python3
> +    dbus
> +    vala
> +  ];
> +
> +  builtInputs = [ glib glib-networking ];

`s/builtInputs/buildInputs/`
