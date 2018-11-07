From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.12.3 -> 1.14.0
Date: Wed, 07 Nov 2018 19:52:03 +0000
Message-ID: <49878.c436755296@nixpkgs.nixlore.dev>
In-Reply-To: <49878@nixpkgs.nixlore.dev>
References: <49878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49878#issuecomment-436755296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49878&attempt_id=4964f5bf-c2cf-4434-a4c4-ea26516f970b)

The following builds were skipped because they don't evaluate on aarch64-linux: makemkv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
