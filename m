From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add licenses
Date: Wed, 10 Oct 2018 01:52:25 +0000
Message-ID: <48136.c428410762@nixpkgs.nixlore.dev>
In-Reply-To: <48136@nixpkgs.nixlore.dev>
References: <48136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48136#issuecomment-428410762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48136&attempt_id=d65f0748-e4f5-42ff-ad3b-63ee100f08de)

Attempted: harfbuzz, par

The following builds were skipped because they don't evaluate on aarch64-linux: xen

Partial log (click to expand)
```
b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.02 MiB download, 0.05 MiB unpacked):
  /nix/store/rx64ygabcmwaz20v3qqh6d7zh8v8crh5-par-1.52
copying path '/nix/store/rx64ygabcmwaz20v3qqh6d7zh8v8crh5-par-1.52' from 'https://cache.nixos.org'...
/nix/store/44c0yc6w5warvdlj48adhr1q2zxxj3qd-harfbuzz-1.8.8
/nix/store/rx64ygabcmwaz20v3qqh6d7zh8v8crh5-par-1.52
```
