From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: add archive.org link for 5-0-444-0
Date: Sun, 25 Mar 2018 09:19:27 +0000
Message-ID: <37757.c375956435@nixpkgs.nixlore.dev>
In-Reply-To: <37757@nixpkgs.nixlore.dev>
References: <37757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37757#issuecomment-375956435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37757&attempt_id=6ba60ea4-566e-4049-b39e-3c3c6b7856df)

The following builds were skipped because they don't evaluate on aarch64-linux: geogebra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
