From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 2.0.0.5228 -> 2.0.0.5252
Date: Sun, 14 Oct 2018 02:54:43 +0000
Message-ID: <48368.c429592157@nixpkgs.nixlore.dev>
In-Reply-To: <48368@nixpkgs.nixlore.dev>
References: <48368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48368#issuecomment-429592157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48368&attempt_id=1c278cae-d216-450e-85af-0bbd461e10a8)

The following builds were skipped because they don't evaluate on aarch64-linux: sonarr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
