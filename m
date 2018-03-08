From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: 4.4.1 -> 4.5.0
Date: Thu, 08 Mar 2018 21:29:44 +0000
Message-ID: <36566.c371630710@nixpkgs.nixlore.dev>
In-Reply-To: <36566@nixpkgs.nixlore.dev>
References: <36566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36566#issuecomment-371630710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36566&attempt_id=91ed8487-2d77-4d63-ba74-4fb976a04c8f)

Partial log (click to expand)
```
Package ‘google-play-music-desktop-player-4.5.0’ in /var/lib/gc-of-borg/nix-test-rs-16/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-16/pkgs/applications/audio/google-play-music-desktop-player/default.nix:74 is not supported on ‘aarch64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
