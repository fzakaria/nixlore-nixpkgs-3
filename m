From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.9.2 -> 0.9.3
Date: Mon, 19 Nov 2018 03:16:44 +0000
Message-ID: <50662.c439759683@nixpkgs.nixlore.dev>
In-Reply-To: <50662@nixpkgs.nixlore.dev>
References: <50662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50662#issuecomment-439759683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50662&attempt_id=9d8e6d24-cf19-46f5-8e1e-7d1f24fd7fe9)

The following builds were skipped because they don't evaluate on x86_64-darwin: padthv1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
