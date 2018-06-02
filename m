From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.aeon: 0.9.14.0 -> 0.12.0.0
Date: Sat, 02 Jun 2018 04:36:59 +0000
Message-ID: <41384.c394057743@nixpkgs.nixlore.dev>
In-Reply-To: <41384@nixpkgs.nixlore.dev>
References: <41384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41384#issuecomment-394057743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41384&attempt_id=be42f12f-68a2-46ab-93c0-aba7963f0b1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.aeon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
