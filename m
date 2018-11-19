From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.29.2 -> 3.30.0
Date: Mon, 19 Nov 2018 08:38:36 +0000
Message-ID: <50686.c439812048@nixpkgs.nixlore.dev>
In-Reply-To: <50686@nixpkgs.nixlore.dev>
References: <50686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50686#issuecomment-439812048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50686&attempt_id=53b31b61-1e00-44ea-9c9e-37280be222b1)

The following builds were skipped because they don't evaluate on x86_64-darwin: mopidy-iris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
