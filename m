From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 16 Nov 2019 08:07:09 +0000
Message-ID: <63720.c554615320@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-554615320
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried with the `<nixpkgs/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix>` approach and `nixos-rebuild switch`ed. The end results are a bit... weird.

SSH is still not autostarted, `nixos` user is still there (even though none of my new generated configs import anything other than `hardware-configuration.nix`), but all of the things in the new config are preserved.

Edit1: made a new issue https://github.com/NixOS/nixpkgs/issues/73487
