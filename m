From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.anthy: 1.5.9 -> 1.5.10
Date: Thu, 22 Mar 2018 20:03:57 +0000
Message-ID: <37649.c375439427@nixpkgs.nixlore.dev>
In-Reply-To: <37649@nixpkgs.nixlore.dev>
References: <37649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37649#issuecomment-375439427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37649&attempt_id=daff1efd-c316-4b66-b101-f2c666cda920)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.anthy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
