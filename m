From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: 0.12.0 -> 0.13.0
Date: Wed, 04 Jul 2018 03:55:23 +0000
Message-ID: <42972.c402355894@nixpkgs.nixlore.dev>
In-Reply-To: <42972@nixpkgs.nixlore.dev>
References: <42972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42972#issuecomment-402355894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42972&attempt_id=8fa3b02d-c163-4ec3-aa1b-702104382b32)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxqt.pcmanfm-qt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
