From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icedtea8_web: 1.6.2 -> 1.7.1
Date: Mon, 02 Apr 2018 18:06:49 +0000
Message-ID: <38347.c377996699@nixpkgs.nixlore.dev>
In-Reply-To: <38347@nixpkgs.nixlore.dev>
References: <38347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38347#issuecomment-377996699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38347&attempt_id=a438ed6b-e60d-414b-8d0e-95d7419cdb7b)

The following builds were skipped because they don't evaluate on aarch64-linux: icedtea8_web

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
