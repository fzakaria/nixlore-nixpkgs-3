From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.aeon: 0.12.0.0 -> 0.12.6.0
Date: Wed, 21 Nov 2018 09:35:28 +0000
Message-ID: <50663.c440597350@nixpkgs.nixlore.dev>
In-Reply-To: <50663@nixpkgs.nixlore.dev>
References: <50663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50663#issuecomment-440597350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50663&attempt_id=fb5f8061-8927-41d0-b765-7ce90c1f7672)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.aeon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
