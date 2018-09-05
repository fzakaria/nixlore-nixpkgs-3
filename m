From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jackett: 0.9.41 -> 0.10.160
Date: Wed, 05 Sep 2018 20:43:29 +0000
Message-ID: <46114.c418874753@nixpkgs.nixlore.dev>
In-Reply-To: <46114@nixpkgs.nixlore.dev>
References: <46114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46114#issuecomment-418874753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46114&attempt_id=540d1422-f06a-424f-b6fa-c9828e69504f)

The following builds were skipped because they don't evaluate on aarch64-linux: jackett

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
