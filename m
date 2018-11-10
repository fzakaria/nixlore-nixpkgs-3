From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.m17n: 1.3.4 -> 1.4.1
Date: Sat, 10 Nov 2018 00:01:48 +0000
Message-ID: <50089.c437532702@nixpkgs.nixlore.dev>
In-Reply-To: <50089@nixpkgs.nixlore.dev>
References: <50089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50089#issuecomment-437532702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50089&attempt_id=56b75f55-2121-4509-be83-6eb12fd69d7e)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.m17n

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
