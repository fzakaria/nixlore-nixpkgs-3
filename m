From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.14 -> 2.4.15
Date: Fri, 09 Nov 2018 23:46:07 +0000
Message-ID: <50087.c437530446@nixpkgs.nixlore.dev>
In-Reply-To: <50087@nixpkgs.nixlore.dev>
References: <50087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50087#issuecomment-437530446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50087&attempt_id=f78b1c37-db26-4c3a-a298-cb3423fa72c6)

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
