From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.9.1 -> 2018.10.1
Date: Wed, 07 Nov 2018 08:09:38 +0000
Message-ID: <49775.c436538869@nixpkgs.nixlore.dev>
In-Reply-To: <49775@nixpkgs.nixlore.dev>
References: <49775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49775#issuecomment-436538869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49775&attempt_id=fce5735c-7fa6-4534-8685-7f634f927ed6)

The following builds were skipped because they don't evaluate on x86_64-linux: vscode-extensions.ms-python.python

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
