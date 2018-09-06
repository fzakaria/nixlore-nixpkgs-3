From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.parity-ui: 0.2.8 -> 0.3.4
Date: Thu, 06 Sep 2018 22:31:27 +0000
Message-ID: <46219.c419262315@nixpkgs.nixlore.dev>
In-Reply-To: <46219@nixpkgs.nixlore.dev>
References: <46219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46219#issuecomment-419262315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46219&attempt_id=9e5e6ad6-f124-43d9-a456-77ac5803a71a)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.parity-ui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
