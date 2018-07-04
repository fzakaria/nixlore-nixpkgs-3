From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-indicator-applet: 1.20.0 -> 1.20.1
Date: Wed, 04 Jul 2018 05:59:03 +0000
Message-ID: <42992.c402371875@nixpkgs.nixlore.dev>
In-Reply-To: <42992@nixpkgs.nixlore.dev>
References: <42992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42992#issuecomment-402371875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42992&attempt_id=fc556ae1-d444-4b0a-82aa-1cdf40d6aead)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-indicator-applet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
