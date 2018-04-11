From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.3.1 -> 2.3.2
Date: Wed, 11 Apr 2018 18:35:29 +0000
Message-ID: <38771.c380553112@nixpkgs.nixlore.dev>
In-Reply-To: <38771@nixpkgs.nixlore.dev>
References: <38771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38771#issuecomment-380553112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38771&attempt_id=8cec89f3-5f91-4756-b002-b47897bff484)

The following builds were skipped because they don't evaluate on aarch64-linux: apktool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
