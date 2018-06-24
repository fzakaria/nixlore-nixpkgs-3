From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-screensaver: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 04:13:07 +0000
Message-ID: <42483.c399727599@nixpkgs.nixlore.dev>
In-Reply-To: <42483@nixpkgs.nixlore.dev>
References: <42483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42483#issuecomment-399727599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42483&attempt_id=4ed11546-f386-41bc-bd8d-fb047d975682)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-screensaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
