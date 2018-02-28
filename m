From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_spidermonkey=5F52:_52.2.1gnome1_=E2=86=92_52.6.?= =?utf-8?q?0?=
Date: Wed, 28 Feb 2018 12:40:04 +0000
Message-ID: <35592.c369227178@nixpkgs.nixlore.dev>
In-Reply-To: <35592@nixpkgs.nixlore.dev>
References: <35592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35592#issuecomment-369227178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35592&attempt_id=8d5c2a10-8732-4f23-b827-79bccedb5306)

Partial log (click to expand)
```
Package ‘spidermonkey-52.6.0’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/interpreters/spidermonkey/52.nix:47 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
