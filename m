From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.12 -> 14.29.17
Date: Thu, 12 Jul 2018 19:45:43 +0000
Message-ID: <43429.c404628874@nixpkgs.nixlore.dev>
In-Reply-To: <43429@nixpkgs.nixlore.dev>
References: <43429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43429#issuecomment-404628874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43429&attempt_id=7b13f04d-c1ee-4ccd-9e04-4a798a3e1da7)

The following builds were skipped because they don't evaluate on aarch64-linux: jmol

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
