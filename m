From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 0.17.6 -> 0.19.0
Date: Mon, 01 Oct 2018 04:55:57 +0000
Message-ID: <47573.c425789312@nixpkgs.nixlore.dev>
In-Reply-To: <47573@nixpkgs.nixlore.dev>
References: <47573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47573#issuecomment-425789312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47573&attempt_id=dea42f09-45ed-4dae-83b2-726e793ad8b0)

The following builds were skipped because they don't evaluate on aarch64-linux: vscode-extensions.ms-vscode.cpptools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
