From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 29.0.0.171 -> 30.0.0.113
Date: Thu, 07 Jun 2018 19:41:40 +0000
Message-ID: <41645.c395541090@nixpkgs.nixlore.dev>
In-Reply-To: <41645@nixpkgs.nixlore.dev>
References: <41645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41645#issuecomment-395541090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41645&attempt_id=281c5e18-a6dd-44ee-bfe3-b5863027e07d)

The following builds were skipped because they don't evaluate on aarch64-linux: flashplayer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
