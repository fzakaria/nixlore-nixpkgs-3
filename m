From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallels-guest.nix is broken
Date: Sat, 25 Nov 2017 01:35:39 +0000
Message-ID: <31882.c346911766@nixpkgs.nixlore.dev>
In-Reply-To: <31882@nixpkgs.nixlore.dev>
References: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-346911766
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srid  My pr downloads prl-tools automatically, but I think it's only been
merged into master so far (so you would have to cherry pick it into your own 17.09 fork). What version of parallels are you using? With my
PR you can override the version in your configuration.nix using nixpkgs overlays so it downloads
the correct one – I'll probably post an example at some point.

On Fri, Nov 24, 2017, 18:55 Sridhar Ratnakumar <notifications@github.com>
wrote:

> @orivej <https://github.com/orivej> I located the file you must be
> referring to here:
> /nix/store/8nl96y7kw759aw7zlfxdck3bvrj95b31-nixos-17.09.2075.ac35504065/nixos/pkgs/os-specific/linux/prl-tools/default.nix
> but it is not editable. I wonder if you meant something else?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-346910176>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ADWHbd0-YX9Aw1ibbgTRA_XU95SYREluks5s52WFgaJpZM4QlKwS>
> .
>
--
Luke Adams
