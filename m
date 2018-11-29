From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 2.0.0 -> 2.1.1
Date: Thu, 29 Nov 2018 20:27:39 +0000
Message-ID: <51247.c442981398@nixpkgs.nixlore.dev>
In-Reply-To: <51247@nixpkgs.nixlore.dev>
References: <51247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51247#issuecomment-442981398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51247&attempt_id=fec57e02-4a97-43e7-9f8e-53dfc9c36791)

The following builds were skipped because they don't evaluate on aarch64-linux: cockroachdb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
