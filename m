From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1230.1552
Date: Tue, 08 Dec 2026 22:44:40 +0000
Message-ID: <593842.rc4848858101@nixpkgs.nixlore.dev>
In-Reply-To: <593842.rc4832936387@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.rc4832936387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4848858101
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208224440.7px779TP0wgq9bvqvk8GM2nlFLmAEivhq82ph1PDtlA@z>

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        libxkbcommon
> +        libGL
> +        wayland
> +        vulkan-loader
> +        dbus
> +      ]
> +    }" $out/bin/OpenRB-338
> +  '';

I cant find anything in the [scripts](https://github.com/pingw33n/OpenRB-338/tree/main/scripts). The stripping step occurs in patchelf itself as far as I can understand (https://github.com/NixOS/nixpkgs/blob/75f9d86dcf058b590ffbb52a2b68a92769e1d17e/pkgs/development/tools/misc/patchelf/setup-hook.sh#L18)
