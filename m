From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyre: 0.0.14 -> 0.0.17
Date: Sat, 03 Nov 2018 02:00:00 +0000
Message-ID: <49629.c435552130@nixpkgs.nixlore.dev>
In-Reply-To: <49629@nixpkgs.nixlore.dev>
References: <49629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49629#issuecomment-435552130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49629&attempt_id=d8685a03-92f4-4eeb-84b3-7d5c48b367c6)

The following builds were skipped because they don't evaluate on aarch64-linux: pyre

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
