From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: 1.13.5.5291 -> 1.13.8.5395
Date: Sun, 30 Sep 2018 18:29:48 +0000
Message-ID: <47562.c425741057@nixpkgs.nixlore.dev>
In-Reply-To: <47562@nixpkgs.nixlore.dev>
References: <47562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47562#issuecomment-425741057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47562&attempt_id=beec5cb7-059e-4ef1-9a00-dff06713f0a4)

The following builds were skipped because they don't evaluate on aarch64-linux: plex

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
