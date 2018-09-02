From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[18.03]_gnome3.geary:_0.12.3_=E2=86=92_0.12.4_(?= =?utf-8?q?cherry-picked_from_master)?=
Date: Sun, 02 Sep 2018 09:47:47 +0000
Message-ID: <45938.c417917774@nixpkgs.nixlore.dev>
In-Reply-To: <45938@nixpkgs.nixlore.dev>
References: <45938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45938#issuecomment-417917774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45938&attempt_id=93d91062-45d1-4432-b0b0-8a54f262ab70)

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
