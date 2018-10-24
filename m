From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.python-caja: 1.20.0 -> 1.20.1
Date: Wed, 24 Oct 2018 18:32:22 +0000
Message-ID: <49065.c432776712@nixpkgs.nixlore.dev>
In-Reply-To: <49065@nixpkgs.nixlore.dev>
References: <49065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49065#issuecomment-432776712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49065&attempt_id=0b967528-76a2-4a41-8878-ab35936ead79)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.python-caja

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
