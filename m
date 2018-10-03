From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.1.1 -> 2.1.2
Date: Wed, 03 Oct 2018 17:53:54 +0000
Message-ID: <47786.c426733781@nixpkgs.nixlore.dev>
In-Reply-To: <47786@nixpkgs.nixlore.dev>
References: <47786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47786#issuecomment-426733781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47786&attempt_id=d12b5da2-bd26-42c5-8052-9298eb474efe)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.typing-booster-unwrapped

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
