From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-calc: 1.20.1 -> 1.20.2
Date: Tue, 19 Jun 2018 12:17:21 +0000
Message-ID: <42227.c398378254@nixpkgs.nixlore.dev>
In-Reply-To: <42227@nixpkgs.nixlore.dev>
References: <42227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42227#issuecomment-398378254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42227&attempt_id=7db6fa7e-0918-4a5f-8b54-a137eb45a183)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-calc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
