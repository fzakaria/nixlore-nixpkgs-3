From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-themes: 3.22.16 -> 3.22.17
Date: Wed, 06 Jun 2018 07:54:37 +0000
Message-ID: <41541.c394976406@nixpkgs.nixlore.dev>
In-Reply-To: <41541@nixpkgs.nixlore.dev>
References: <41541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41541#issuecomment-394976406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41541&attempt_id=6f878e88-f2f8-46bb-a4f3-7862c914b10a)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-themes

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
