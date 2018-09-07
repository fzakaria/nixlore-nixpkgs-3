From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.92 -> 3.94.0.132
Date: Fri, 07 Sep 2018 11:28:10 +0000
Message-ID: <46302.c419411035@nixpkgs.nixlore.dev>
In-Reply-To: <46302@nixpkgs.nixlore.dev>
References: <46302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46302#issuecomment-419411035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46302&attempt_id=980a0d23-fa49-4dad-8ae6-dbcbb5688955)

The following builds were skipped because they don't evaluate on x86_64-darwin: adapta-gtk-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
