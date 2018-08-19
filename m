From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqldeveloper_18: init at 18.2.0.183.1748
Date: Sun, 19 Aug 2018 15:47:58 +0000
Message-ID: <45341.c414136453@nixpkgs.nixlore.dev>
In-Reply-To: <45341@nixpkgs.nixlore.dev>
References: <45341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45341#issuecomment-414136453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45341&attempt_id=e48e6b81-233b-40b9-93a4-14c8ec807719)

The following builds were skipped because they don't evaluate on x86_64-darwin: sqldeveloper, sqldeveloper_18

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
