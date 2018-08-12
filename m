From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.0.5-1 -> 1.0.6-1
Date: Sun, 12 Aug 2018 22:30:16 +0000
Message-ID: <44950.c412376375@nixpkgs.nixlore.dev>
In-Reply-To: <44950@nixpkgs.nixlore.dev>
References: <44950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44950#issuecomment-412376375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44950&attempt_id=c069563a-03bc-410a-8bd8-8930191e2325)

The following builds were skipped because they don't evaluate on x86_64-darwin: protonmail-bridge

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
