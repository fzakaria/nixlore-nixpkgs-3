From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.2 -> 0.12.3
Date: Thu, 14 Jun 2018 11:54:22 +0000
Message-ID: <42001.c397268010@nixpkgs.nixlore.dev>
In-Reply-To: <42001@nixpkgs.nixlore.dev>
References: <42001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42001#issuecomment-397268010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42001&attempt_id=2e53363d-c67e-4fe2-879e-3b8768e1478c)

The following builds were skipped because they don't evaluate on x86_64-darwin: libfilezilla

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
