From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Sun, 05 Mar 2017 11:20:15 +0000
Message-ID: <23510.rc104310212@nixpkgs.nixlore.dev>
In-Reply-To: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r104310212
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -0,0 +1,73 @@
> [...]
> +[rust-overlay.nix](https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay.nix)
> +in the `~/.config/nixpkgs/overlays` directory.
> +
> +    $ git clone https://github.com/mozilla/nixpkgs-mozilla.git
> +    $ mkdir -p  ~/.config/nixpkgs/overlays
> +    $ ln -s $(pwd)/nixpkgs-mozilla/rust-overlay.nix ~/.config/nixpkgs/overlays/rust-overlay.nix
> +
> +Once installed, one can install the latest versions with the following commands:

self-nit: the following *command*:
