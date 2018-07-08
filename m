From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 07:35:03 +0000
Message-ID: <43193.c403269003@nixpkgs.nixlore.dev>
In-Reply-To: <43193@nixpkgs.nixlore.dev>
References: <43193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43193#issuecomment-403269003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43193&attempt_id=5024bae6-15ad-48ce-becd-885a07c39b70)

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
