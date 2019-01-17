From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:28:53 +0000
Message-ID: <48637.rc248528844@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248528844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/elementary-code/default.nix b/pkgs/desktops/elementary/apps/elementary-code/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    libpeas
> +    libsoup
> +    vte
> +    webkitgtk
> +    zeitgeist
> +  ];
> +
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ editorconfig-core-c ];

https://github.com/elementary/code/pull/626
