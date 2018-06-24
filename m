From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.obconf-qt: 0.12.0 -> 0.13.0
Date: Sun, 24 Jun 2018 03:39:39 +0000
Message-ID: <42475.c399726573@nixpkgs.nixlore.dev>
In-Reply-To: <42475@nixpkgs.nixlore.dev>
References: <42475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42475#issuecomment-399726573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42475&attempt_id=0f8e7442-de12-4b45-847e-416e8a17d9e4)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxqt.obconf-qt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
