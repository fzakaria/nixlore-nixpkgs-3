From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: 0.14.0 -> 0.15.0
Date: Sun, 24 Dec 2017 16:28:59 +0000
Message-ID: <31375.c353793030@nixpkgs.nixlore.dev>
In-Reply-To: <31375@nixpkgs.nixlore.dev>
References: <31375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31375#issuecomment-353793030
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the channel `nixos-unstable-small`, I get this warnings when running sway 0.15.0:

1. `Sway does not have CAP_SYS_PTRACE`, which is related to this solved [issue](//github.com/swaywm/sway/issues/1346).

2. `Connection is null, cannot init SNI host`, which dispears when I use [`dbus-launch sway`](//github.com/NixOS/nixpkgs/pull/30493#issuecomment-338224367)

EDIT: [conf.nix](//github.com/concatime/dotfiles/blob/master/configuration.nix)
