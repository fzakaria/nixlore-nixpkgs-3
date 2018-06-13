From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: init at 20180613
Date: Wed, 13 Jun 2018 22:58:22 +0000
Message-ID: <41893.c397114241@nixpkgs.nixlore.dev>
In-Reply-To: <41893@nixpkgs.nixlore.dev>
References: <41893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41893#issuecomment-397114241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41893&attempt_id=f8a3c7e8-ea94-4ff9-b73f-877214b62733)

The following builds were skipped because they don't evaluate on x86_64-darwin: asc-key-to-qr-code-gif

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
