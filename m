From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-player-info: 23 -> 24
Date: Fri, 24 Aug 2018 08:44:12 +0000
Message-ID: <45556.c415694553@nixpkgs.nixlore.dev>
In-Reply-To: <45556@nixpkgs.nixlore.dev>
References: <45556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45556#issuecomment-415694553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45556&attempt_id=aec459c2-dad3-408d-a28e-c4a6fa3a39a1)

The following builds were skipped because they don't evaluate on x86_64-darwin: media-player-info

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
