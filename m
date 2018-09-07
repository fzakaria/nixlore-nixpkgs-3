From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.17 -> 14.29.19
Date: Fri, 07 Sep 2018 03:06:19 +0000
Message-ID: <46268.c419307634@nixpkgs.nixlore.dev>
In-Reply-To: <46268@nixpkgs.nixlore.dev>
References: <46268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46268#issuecomment-419307634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46268&attempt_id=6bab05ba-985d-4140-bec3-bfa4765c3e50)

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
