From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keybinder3: 0.3.0 -> 0.3.2
Date: Mon, 19 Nov 2018 13:21:10 +0000
Message-ID: <50718.c439890343@nixpkgs.nixlore.dev>
In-Reply-To: <50718@nixpkgs.nixlore.dev>
References: <50718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50718#issuecomment-439890343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50718&attempt_id=471b8b1a-51bf-4abd-a0c5-723eda56e6d9)

The following builds were skipped because they don't evaluate on x86_64-darwin: keybinder3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
