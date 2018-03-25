From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: 5-0-382-0 -> 5-0-444-0
Date: Sun, 25 Mar 2018 06:46:25 +0000
Message-ID: <37438.c375949407@nixpkgs.nixlore.dev>
In-Reply-To: <37438@nixpkgs.nixlore.dev>
References: <37438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37438#issuecomment-375949407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37438&attempt_id=02a49d61-1118-4dac-850d-08c2084ad7ed)

The following builds were skipped because they don't evaluate on x86_64-darwin: geogebra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
