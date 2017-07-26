From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Wed, 26 Jul 2017 12:38:37 +0000
Message-ID: <8160.c318040529@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-318040529
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, would it be possible to map the nix.* options to equivalent build
cli options, and have a --no-map-nix-options flag for when that is not
desired?

On Wed, Jun 14, 2017 at 6:22 PM Michael Bishop <notifications@github.com>
wrote:

> you can also nixos-rebuild --option build-cores 12 to temporarily
> override any option at runtime
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-308483791>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlhY3jojaWrt-Q0iaCscT4qW8ihEjks5sEAipgaJpZM4E3MWz>
> .
>
