From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-go: 0.0.20180519 -> 0.0.20180531
Date: Sat, 09 Jun 2018 03:57:36 +0000
Message-ID: <41735.c395937463@nixpkgs.nixlore.dev>
In-Reply-To: <41735@nixpkgs.nixlore.dev>
References: <41735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41735#issuecomment-395937463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41735&attempt_id=7548f9e6-40d4-4d6b-93c8-ed7eb5b57657)

The following builds were skipped because they don't evaluate on x86_64-linux: wireguard-go

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
