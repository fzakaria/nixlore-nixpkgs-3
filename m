From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol: 0.4.2 -> 0.4.4
Date: Wed, 19 Sep 2018 07:22:29 +0000
Message-ID: <46868.c422687121@nixpkgs.nixlore.dev>
In-Reply-To: <46868@nixpkgs.nixlore.dev>
References: <46868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46868#issuecomment-422687121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46868&attempt_id=4467a1d3-9791-4ddf-b257-ec5abbb292c5)

The following builds were skipped because they don't evaluate on aarch64-linux: ddccontrol

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
