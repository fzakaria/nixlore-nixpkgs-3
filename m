From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.26 -> 14.29.28
Date: Sat, 10 Nov 2018 00:32:16 +0000
Message-ID: <50092.c437537281@nixpkgs.nixlore.dev>
In-Reply-To: <50092@nixpkgs.nixlore.dev>
References: <50092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50092#issuecomment-437537281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50092&attempt_id=04f60b94-f7c8-4006-95f3-e24bd3c99ffa)

The following builds were skipped because they don't evaluate on aarch64-linux: jmol

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
