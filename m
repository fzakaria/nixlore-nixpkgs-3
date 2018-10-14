From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 14178 -> 14289
Date: Sun, 14 Oct 2018 15:22:44 +0000
Message-ID: <48418.c429635214@nixpkgs.nixlore.dev>
In-Reply-To: <48418@nixpkgs.nixlore.dev>
References: <48418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48418#issuecomment-429635214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48418&attempt_id=8fe1f357-cb30-4d86-8ddd-896f3e65bc0e)

The following builds were skipped because they don't evaluate on aarch64-linux: josm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
