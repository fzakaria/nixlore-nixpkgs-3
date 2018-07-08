From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-engines.anthy: 0.2.2 -> 0.2.3
Date: Sun, 08 Jul 2018 10:22:19 +0000
Message-ID: <43208.c403277656@nixpkgs.nixlore.dev>
In-Reply-To: <43208@nixpkgs.nixlore.dev>
References: <43208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43208#issuecomment-403277656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43208&attempt_id=e9e24960-40ef-4d19-af55-e5107f90ed1b)

The following builds were skipped because they don't evaluate on x86_64-darwin: fcitx-engines.anthy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
