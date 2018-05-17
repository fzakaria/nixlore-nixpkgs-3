From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.parity-ui: 0.1.1 -> 0.2.1
Date: Thu, 17 May 2018 09:38:05 +0000
Message-ID: <40647.c389807542@nixpkgs.nixlore.dev>
In-Reply-To: <40647@nixpkgs.nixlore.dev>
References: <40647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40647#issuecomment-389807542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40647&attempt_id=e542bce4-c3cc-462c-8f95-9ba06aa41e01)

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
