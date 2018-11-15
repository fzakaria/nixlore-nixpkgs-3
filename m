From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-go: use the correct motion derivation for the dependency
Date: Thu, 15 Nov 2018 02:47:58 +0000
Message-ID: <50381.c438897248@nixpkgs.nixlore.dev>
In-Reply-To: <50381@nixpkgs.nixlore.dev>
References: <50381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50381#issuecomment-438897248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50381&attempt_id=cbd98a5a-6461-4ff0-ab99-ae7e3693aace)

Attempted: go-motion

The following builds were skipped because they don't evaluate on aarch64-linux: vimPlugins.vim-go

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin
```
