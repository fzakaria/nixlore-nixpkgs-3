From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.8 -> 2.2.9
Date: Thu, 02 Aug 2018 18:25:05 +0000
Message-ID: <43431.c410022936@nixpkgs.nixlore.dev>
In-Reply-To: <43431@nixpkgs.nixlore.dev>
References: <43431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43431#issuecomment-410022936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43431&attempt_id=5bb80c5b-14d7-4fea-9d05-d9116b5ea9e3)

Attempted: gnupg

Partial log (click to expand)
```
cannot build derivation '/nix/store/05mn4b9dqm8cj0nl8qlm8d5ypjvyh3fa-apple-framework-QuartzCore.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hdagmg7iahfb00mhwg16div8rvqqaq1a-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v1cl48ladxlj4qw6wa1xaf3mhlwj0dxy-apple-framework-Carbon.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mjkc7hrgr233fpn75i4z58n375i3f3cn-apple-framework-AudioUnit.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pd7q1zn9mjxxyira8hhp297saxqi4hps-apple-framework-AudioToolbox.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qyicybba0zdn7qxvvlsfy5lafcwfaqv1-apple-framework-AppKit.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lwvl9jqxgiajqs18wxx0zwfx7n0mzzk2-apple-framework-Cocoa.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qzcnll7jhnqg9gjvswmdqh5dqwiy4sqx-pinentry-mac-0.9.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hpfxipmj96mmshq3vcfh6dfrfzmzqh0s-gnupg-2.2.9.drv': 3 dependencies couldn't be built
error: build of '/nix/store/hpfxipmj96mmshq3vcfh6dfrfzmzqh0s-gnupg-2.2.9.drv' failed
```
