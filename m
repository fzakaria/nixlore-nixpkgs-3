From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epson-workforce-635-nx625-series: init at 1.0.1
Date: Sun, 21 Oct 2018 22:05:50 +0000
Message-ID: <48752.c431708362@nixpkgs.nixlore.dev>
In-Reply-To: <48752@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752#issuecomment-431708362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48752&attempt_id=22ffdf1f-b73d-49c1-8804-216de03a881b)

The following builds were skipped because they don't evaluate on x86_64-darwin: epson-workforce-635-nx625-series

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
