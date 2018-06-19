From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.1 -> 1.20.2
Date: Tue, 19 Jun 2018 16:12:12 +0000
Message-ID: <42249.c398456697@nixpkgs.nixlore.dev>
In-Reply-To: <42249@nixpkgs.nixlore.dev>
References: <42249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42249#issuecomment-398456697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42249&attempt_id=abfff489-c70f-4230-b1d8-d580f8059948)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.libmatekbd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
