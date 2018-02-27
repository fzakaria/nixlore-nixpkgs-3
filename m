From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-gtk-greeter: 2.0.3 -> 2.0.4
Date: Tue, 27 Feb 2018 15:01:29 +0000
Message-ID: <35856.c368906752@nixpkgs.nixlore.dev>
In-Reply-To: <35856@nixpkgs.nixlore.dev>
References: <35856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35856#issuecomment-368906752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35856&attempt_id=38130c64-e096-4b99-a4ae-9cb15dec785f)

Partial log (click to expand)
```
Package ‘lightdm-gtk-greeter-2.0.4’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix:15 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
