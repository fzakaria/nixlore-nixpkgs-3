From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: 4.5.0 -> 4.6.1
Date: Sat, 25 Aug 2018 07:41:23 +0000
Message-ID: <45612.c415949744@nixpkgs.nixlore.dev>
In-Reply-To: <45612@nixpkgs.nixlore.dev>
References: <45612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45612#issuecomment-415949744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45612&attempt_id=3197f6f8-8d2d-4ecd-b1dd-989f494a9da4)

The following builds were skipped because they don't evaluate on aarch64-linux: google-play-music-desktop-player

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
