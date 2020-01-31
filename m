From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphui: init at 1.1.1
Date: Fri, 31 Jan 2020 00:41:51 +0000
Message-ID: <78021.rc373268177@nixpkgs.nixlore.dev>
In-Reply-To: <78021.patch.d68ae2cf0e14@nixpkgs.nixlore.dev>
References: <78021@nixpkgs.nixlore.dev> <78021.patch.d68ae2cf0e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78021#discussion_r373268177
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/graphui/default.nix b/pkgs/applications/graphics/graphui/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    pkg-config
> +    python3
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    desktop-file-utils
> +    glib

it doesn't seem they include this as a `dependency` object in meson. Will PR that.
