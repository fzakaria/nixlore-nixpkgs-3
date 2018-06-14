From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] webkitgtk: 2.20.2 -> 2.20.3
Date: Thu, 14 Jun 2018 18:47:15 +0000
Message-ID: <42030.c397399812@nixpkgs.nixlore.dev>
In-Reply-To: <42030@nixpkgs.nixlore.dev>
References: <42030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42030#issuecomment-397399812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42030&attempt_id=24807c1e-6a9a-4cf6-b919-bc26c9cd5e57)

The following builds were skipped because they don't evaluate on x86_64-darwin: webkitgtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
