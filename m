From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gusb:_0.2.11_=E2=86=92_0.3.0?=
Date: Fri, 26 Oct 2018 20:33:14 +0000
Message-ID: <49183.c433535075@nixpkgs.nixlore.dev>
In-Reply-To: <49183@nixpkgs.nixlore.dev>
References: <49183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49183#issuecomment-433535075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49183&attempt_id=32032b26-7fc8-49d2-85fa-381d6f680dab)

The following builds were skipped because they don't evaluate on x86_64-darwin: gusb, hwdata

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
