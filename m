From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.parity-ui: 0.2.5 -> 0.2.8
Date: Fri, 13 Jul 2018 06:04:21 +0000
Message-ID: <43460.c404735131@nixpkgs.nixlore.dev>
In-Reply-To: <43460@nixpkgs.nixlore.dev>
References: <43460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43460#issuecomment-404735131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43460&attempt_id=6d097826-9035-4187-81d3-bde5fcc4a941)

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
