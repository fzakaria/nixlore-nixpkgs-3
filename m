From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pipewire:_0.1.8_=E2=86=92_0.1.9?=
Date: Tue, 27 Feb 2018 17:28:38 +0000
Message-ID: <35883.c368958840@nixpkgs.nixlore.dev>
In-Reply-To: <35883@nixpkgs.nixlore.dev>
References: <35883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35883#issuecomment-368958840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35883&attempt_id=6f75e285-57c9-4e60-9700-3cb178d221e1)

Partial log (click to expand)
```
Package ‘mutter-3.26.2’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/desktops/gnome-3/core/mutter/default.nix:7 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
