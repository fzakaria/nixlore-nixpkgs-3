From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.0.6-1 -> 1.1.0-1
Date: Wed, 31 Oct 2018 19:22:35 +0000
Message-ID: <49517.c434815697@nixpkgs.nixlore.dev>
In-Reply-To: <49517@nixpkgs.nixlore.dev>
References: <49517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49517#issuecomment-434815697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49517&attempt_id=2c3ef3e8-47fd-4454-abaf-39ca643fa81b)

The following builds were skipped because they don't evaluate on aarch64-linux: protonmail-bridge

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
