From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 13:29:57 +0000
Message-ID: <56046.rc258037613@nixpkgs.nixlore.dev>
In-Reply-To: <56046.rc258020870@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.rc258020870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258037613
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib systemd polkit
> +  ];
> +
> +  postPatch = ''
> +    echo '#!/bin/sh' > scripts/meson-install.sh

Will move to a patch.
