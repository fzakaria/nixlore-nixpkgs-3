From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: 5-0-382-0 -> 5-0-444-0
Date: Sun, 25 Mar 2018 06:46:30 +0000
Message-ID: <37438.c375949412@nixpkgs.nixlore.dev>
In-Reply-To: <37438@nixpkgs.nixlore.dev>
References: <37438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37438#issuecomment-375949412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37438&attempt_id=df5ea870-0bfd-4687-8421-2c4412fa277b)

The following builds were skipped because they don't evaluate on x86_64-linux: geogebra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
