From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.56.12 -> 0.56.15 (70.0.3538.77 -> 70.0.3538.110)
Date: Thu, 29 Nov 2018 01:47:26 +0000
Message-ID: <51194.c442674874@nixpkgs.nixlore.dev>
In-Reply-To: <51194@nixpkgs.nixlore.dev>
References: <51194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51194#issuecomment-442674874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51194&attempt_id=435b6048-0847-462e-9c64-5604bf76a697)

The following builds were skipped because they don't evaluate on aarch64-linux: brave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
