From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.qtawesome: 0.5.1 -> 0.5.2
Date: Sun, 18 Nov 2018 22:48:35 +0000
Message-ID: <50603.c439733113@nixpkgs.nixlore.dev>
In-Reply-To: <50603@nixpkgs.nixlore.dev>
References: <50603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50603#issuecomment-439733113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50603&attempt_id=ca7478a8-47dd-4d98-bf7f-2e1b303b8401)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.qtawesome

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
