From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.11 -> 2.4.13
Date: Fri, 13 Jul 2018 10:03:31 +0000
Message-ID: <43471.c404788241@nixpkgs.nixlore.dev>
In-Reply-To: <43471@nixpkgs.nixlore.dev>
References: <43471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43471#issuecomment-404788241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43471&attempt_id=12d44280-10b0-41ed-9adc-27b0b8a47fbd)

The following builds were skipped because they don't evaluate on aarch64-linux: igv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
