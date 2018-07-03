From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.9.2 -> 0.10.0
Date: Tue, 03 Jul 2018 21:48:58 +0000
Message-ID: <42947.c402301898@nixpkgs.nixlore.dev>
In-Reply-To: <42947@nixpkgs.nixlore.dev>
References: <42947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42947#issuecomment-402301898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42947&attempt_id=607bc4e9-c937-44d7-9e4f-ed7850380497)

The following builds were skipped because they don't evaluate on x86_64-darwin: timescaledb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
