From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: 0.13.3 -> 0.14.0
Date: Sat, 09 Jun 2018 07:36:02 +0000
Message-ID: <37813.c395948078@nixpkgs.nixlore.dev>
In-Reply-To: <37813@nixpkgs.nixlore.dev>
References: <37813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37813#issuecomment-395948078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37813&attempt_id=ba090fdf-fc58-4c74-805a-8ca80540ee2e)

Attempted: spice

The following builds were skipped because they don't evaluate on aarch64-linux: xen

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/fnfmsbxhiws3gvfc218j4ndqkd7d456g-spice-0.14.0.drv
waiting for locks or build slots...
/nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0
```
