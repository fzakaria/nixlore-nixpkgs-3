From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: 3.0.2 -> 3.1.0
Date: Tue, 20 Mar 2018 15:14:58 +0000
Message-ID: <37456.c374635475@nixpkgs.nixlore.dev>
In-Reply-To: <37456@nixpkgs.nixlore.dev>
References: <37456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37456#issuecomment-374635475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37456&attempt_id=45d9428a-8e20-49eb-a094-40c6c90f766e)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsForQt5.kdb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
