From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rangev3: 2017-01-30 -> 0.3.5, build and run tests
Date: Thu, 01 Mar 2018 21:52:20 +0000
Message-ID: <36192.c369743593@nixpkgs.nixlore.dev>
In-Reply-To: <36192@nixpkgs.nixlore.dev>
References: <36192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36192#issuecomment-369743593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36192&attempt_id=fcafc75c-eb05-4785-abd0-0d956fda368c)

Partial log (click to expand)
```
Package ‘telegram-desktop-1.2.6’ in /Users/graham/nix-borg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix:125 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
