From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.13.0.3 -> 0.13.0.4
Date: Sat, 17 Nov 2018 01:43:07 +0000
Message-ID: <50485.c439577220@nixpkgs.nixlore.dev>
In-Reply-To: <50485@nixpkgs.nixlore.dev>
References: <50485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50485#issuecomment-439577220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50485&attempt_id=57e89cbf-df95-43cc-a460-8ea730cab8d8)

The following builds were skipped because they don't evaluate on x86_64-darwin: monero-gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
