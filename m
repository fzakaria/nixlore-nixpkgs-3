From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.2 -> 0.2.3
Date: Sun, 15 Jul 2018 07:25:46 +0000
Message-ID: <43553.c405072880@nixpkgs.nixlore.dev>
In-Reply-To: <43553@nixpkgs.nixlore.dev>
References: <43553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43553#issuecomment-405072880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43553&attempt_id=ef36b07b-c14c-4105-9ad0-6d5c7dae5e20)

The following builds were skipped because they don't evaluate on x86_64-darwin: radiotray-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
