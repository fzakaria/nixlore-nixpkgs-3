From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heaptrack: 2017-10-30 -> 2018-01-28, enable chart goodness
Date: Thu, 08 Feb 2018 03:05:34 +0000
Message-ID: <34723.c363988103@nixpkgs.nixlore.dev>
In-Reply-To: <34723@nixpkgs.nixlore.dev>
References: <34723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34723#issuecomment-363988103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34723&attempt_id=343b3bf8-3b16-4e34-9b67-2bc6a73eb2f1)

Partial log (click to expand)
```
Package ‘heaptrack-2018-01-28’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/tools/profiling/heaptrack/default.nix:25 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
