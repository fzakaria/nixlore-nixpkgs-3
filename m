From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: init at 1.1.0
Date: Tue, 07 Aug 2018 19:39:12 +0000
Message-ID: <44614.c411176789@nixpkgs.nixlore.dev>
In-Reply-To: <44614@nixpkgs.nixlore.dev>
References: <44614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44614#issuecomment-411176789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44614&attempt_id=46e63e2a-7408-42fe-9de7-d13c5cdafa5c)

The following builds were skipped because they don't evaluate on aarch64-linux: ccemux

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
