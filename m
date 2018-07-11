From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-utils: 1.20.1 -> 1.21.0
Date: Wed, 11 Jul 2018 10:25:34 +0000
Message-ID: <43338.c404121226@nixpkgs.nixlore.dev>
In-Reply-To: <43338@nixpkgs.nixlore.dev>
References: <43338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43338#issuecomment-404121226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43338&attempt_id=44ba61d4-ee23-4e87-a3f5-c19d8644b3bd)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-utils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
