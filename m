From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irssi: 1.1.0 -> 1.1.1
Date: Thu, 15 Feb 2018 20:22:52 +0000
Message-ID: <35018.c366050075@nixpkgs.nixlore.dev>
In-Reply-To: <35018@nixpkgs.nixlore.dev>
References: <35018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35018#issuecomment-366050075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35018&attempt_id=bf25ceff-ceb9-4287-b472-f2709b1fd160)

Partial log (click to expand)
```
Package ‘fish-irssi-20130413-e98156bebd’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/applications/networking/irc/irssi/fish/default.nix:4 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
