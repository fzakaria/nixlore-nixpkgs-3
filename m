From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.hangul: 1.5.0 -> 1.5.1
Date: Wed, 08 Aug 2018 22:33:53 +0000
Message-ID: <44771.c411574959@nixpkgs.nixlore.dev>
In-Reply-To: <44771@nixpkgs.nixlore.dev>
References: <44771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44771#issuecomment-411574959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44771&attempt_id=ce234b26-6fc2-43d2-94f6-4b59afab0e5e)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.hangul

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
