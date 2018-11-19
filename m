From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] axis2: 1.6.4 -> 1.7.9
Date: Mon, 19 Nov 2018 23:37:21 +0000
Message-ID: <50805.c440081798@nixpkgs.nixlore.dev>
In-Reply-To: <50805@nixpkgs.nixlore.dev>
References: <50805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50805#issuecomment-440081798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50805&attempt_id=5ca10d57-0300-4805-ae60-ed1602d5181c)

The following builds were skipped because they don't evaluate on aarch64-linux: axis2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
