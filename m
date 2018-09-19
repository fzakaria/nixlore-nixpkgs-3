From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuki-themes: 3.28-1 -> 3.28-3
Date: Wed, 19 Sep 2018 14:11:59 +0000
Message-ID: <46894.c422819409@nixpkgs.nixlore.dev>
In-Reply-To: <46894@nixpkgs.nixlore.dev>
References: <46894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46894#issuecomment-422819409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46894&attempt_id=b5d92a66-194b-4c72-876e-03c6e7522bd3)

The following builds were skipped because they don't evaluate on x86_64-darwin: zuki-themes

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
