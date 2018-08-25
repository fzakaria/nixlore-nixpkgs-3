From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: 4.5.0 -> 4.6.1
Date: Sat, 25 Aug 2018 07:37:52 +0000
Message-ID: <45612.c415949481@nixpkgs.nixlore.dev>
In-Reply-To: <45612@nixpkgs.nixlore.dev>
References: <45612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45612#issuecomment-415949481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45612&attempt_id=2fb0a959-ff6d-4fe9-9f5b-49f1bbb6b140)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-play-music-desktop-player

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
