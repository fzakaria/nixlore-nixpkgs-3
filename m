From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[18.03]_gnome3.geary:_0.12.2_=E2=86=92_0.12.3_(?= =?utf-8?q?cherry-picked_from_master)?=
Date: Mon, 16 Jul 2018 08:45:25 +0000
Message-ID: <43569.c405182213@nixpkgs.nixlore.dev>
In-Reply-To: <43569@nixpkgs.nixlore.dev>
References: <43569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43569#issuecomment-405182213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43569&attempt_id=b90547b9-03b2-440b-9ba7-edcf82c031e3)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.geary

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
