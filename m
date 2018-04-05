From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xf86inputlibinput:_0.26.0_=E2=86=92_0.27.0?=
Date: Thu, 05 Apr 2018 13:40:00 +0000
Message-ID: <38465.c378939465@nixpkgs.nixlore.dev>
In-Reply-To: <38465@nixpkgs.nixlore.dev>
References: <38465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38465#issuecomment-378939465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38465&attempt_id=3c3b4587-e725-4f93-b2b4-b569776407e7)

The following builds were skipped because they don't evaluate on x86_64-darwin: xorg.xf86inputlibinput

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
