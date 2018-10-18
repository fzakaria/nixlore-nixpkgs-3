From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 23:43:00 +0000
Message-ID: <48637.rc226498516@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226485351@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226485351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226498516
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard-plugs/about/default.nix b/pkgs/desktops/elementary/switchboard-plugs/about/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./lspci-path.patch;
> +      pciutils = "${pciutils}";
> +    })
> +    ./remove-update-button.patch

An option for the distro logo would be nice too.
