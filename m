From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Sun, 11 Nov 2018 09:57:17 +0000
Message-ID: <42127.c437656832@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-437656832
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp Hey, someone mentioning having it set up in the nixos IRC-channel the other day.

Here's the piece of log covering this: https://logs.nix.samueldr.com/nixos/2018-11-07#1541583001-1541583306;

This seems to be the relevant links:
https://git.joko.gr/nixos/gummibootr
https://git.joko.gr/joko/etc-nixos/src/master/machines/munch.nix#L10

I haven't tried it myself though.
