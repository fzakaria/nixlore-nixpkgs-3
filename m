From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.1.2 -> 2.1.3
Date: Sat, 10 Nov 2018 00:17:55 +0000
Message-ID: <50090.c437534896@nixpkgs.nixlore.dev>
In-Reply-To: <50090@nixpkgs.nixlore.dev>
References: <50090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50090#issuecomment-437534896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50090&attempt_id=f291666c-3c9f-4876-b9f0-c948fb842504)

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
