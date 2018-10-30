From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl-lib: fix broken startup script
Date: Tue, 30 Oct 2018 15:10:50 +0000
Message-ID: <49185.c434340087@nixpkgs.nixlore.dev>
In-Reply-To: <49185@nixpkgs.nixlore.dev>
References: <49185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49185#issuecomment-434340087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49185&attempt_id=f8029cba-292d-4bfa-b0df-30f8270bc77a)

Attempted: virtualgl

The following builds were skipped because they don't evaluate on aarch64-linux: bumblebee

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/k886nw0bqxxs21n3l2fhlgg0nfv9cfwp-virtualgl-2.5.2.drv
building '/nix/store/k886nw0bqxxs21n3l2fhlgg0nfv9cfwp-virtualgl-2.5.2.drv'...
/nix/store/h5d9y3g8kamgsxawrg9rwml6zblx8zhz-virtualgl-2.5.2
```
