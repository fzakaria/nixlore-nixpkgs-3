From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.39.1 -> 2.40
Date: Thu, 20 Sep 2018 19:40:32 +0000
Message-ID: <47042.c423307774@nixpkgs.nixlore.dev>
In-Reply-To: <47042@nixpkgs.nixlore.dev>
References: <47042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47042#issuecomment-423307774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47042&attempt_id=7189518d-c442-46e0-a352-641433f71ef5)

The following builds were skipped because they don't evaluate on aarch64-linux: keepass

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
