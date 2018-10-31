From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolf-shaper: init at 0.1.6
Date: Wed, 31 Oct 2018 17:24:20 +0000
Message-ID: <49087.c434775627@nixpkgs.nixlore.dev>
In-Reply-To: <49087@nixpkgs.nixlore.dev>
References: <49087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49087#issuecomment-434775627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49087&attempt_id=f6b166d3-35b2-4d96-9ffc-4680ce331e55)

The following builds were skipped because they don't evaluate on aarch64-linux: wolf-shaper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
