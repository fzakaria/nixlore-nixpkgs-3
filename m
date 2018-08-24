From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpad: 5.0.0 -> 5.1.0
Date: Fri, 24 Aug 2018 01:04:38 +0000
Message-ID: <45529.c415619232@nixpkgs.nixlore.dev>
In-Reply-To: <45529@nixpkgs.nixlore.dev>
References: <45529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45529#issuecomment-415619232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45529&attempt_id=a132410f-59c6-4e0d-b3b3-d5a8fec2e642)

The following builds were skipped because they don't evaluate on x86_64-darwin: xpad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
