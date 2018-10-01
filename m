From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.7.0 -> 2018.8.0
Date: Mon, 01 Oct 2018 04:56:35 +0000
Message-ID: <47572.c425789388@nixpkgs.nixlore.dev>
In-Reply-To: <47572@nixpkgs.nixlore.dev>
References: <47572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47572#issuecomment-425789388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47572&attempt_id=4b91a4bb-316f-4e1b-8d6f-2adc545fd0cc)

The following builds were skipped because they don't evaluate on aarch64-linux: vscode-extensions.ms-python.python

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
