From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Wed, 22 Jan 2020 21:26:56 +0000
Message-ID: <77979.rc369812412@nixpkgs.nixlore.dev>
In-Reply-To: <77979.patch.becf4017c565@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.patch.becf4017c565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r369812412
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    pkgconfig
> +    ninja
> +    wrapGAppsHook
> +    cmake

why do we need cmake?
