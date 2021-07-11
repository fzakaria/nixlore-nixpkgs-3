From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Sun, 11 Jul 2021 18:22:16 +0000
Message-ID: <75131.c877842021@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-877842021
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: I don't see anything missing with your config @felschr .

I have updated my config to 45fc7d4 and removed the overlay.
`kitty` and `alacritty` are producing the same errors, and chrome won't function properly unless started with `--enable-features=UseOzonePlatform --ozone-platform=wayland`
`glxinfo` and `glxgears` are working for me, as well as `steam` and `firefox` and `firefox-wayland`.

Note: Seam is installed via `  programs.steam.enable = true;` but this should only be relevant for running games inside steam, not steam itself.
