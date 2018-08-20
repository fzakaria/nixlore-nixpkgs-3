From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] facette: 0.4.0 -> 0.4.1
Date: Mon, 20 Aug 2018 09:45:22 +0000
Message-ID: <45372.c414259556@nixpkgs.nixlore.dev>
In-Reply-To: <45372@nixpkgs.nixlore.dev>
References: <45372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45372#issuecomment-414259556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45372&attempt_id=16d2a75a-e244-4ce5-84ec-a23662b7bfc5)

The following builds were skipped because they don't evaluate on aarch64-linux: facette

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
