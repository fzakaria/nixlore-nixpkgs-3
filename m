From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-session-ui: 4.6.1 -> 4.6.2
Date: Mon, 19 Nov 2018 21:02:28 +0000
Message-ID: <50784.c440040490@nixpkgs.nixlore.dev>
In-Reply-To: <50784@nixpkgs.nixlore.dev>
References: <50784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50784#issuecomment-440040490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50784&attempt_id=1ae628cd-40ad-4688-b14c-fbbc0e75c9c6)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dde-session-ui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
