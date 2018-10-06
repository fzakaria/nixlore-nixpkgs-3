From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: 2.6.0 -> 2.6.1
Date: Sat, 06 Oct 2018 17:30:08 +0000
Message-ID: <47973.c427592139@nixpkgs.nixlore.dev>
In-Reply-To: <47973@nixpkgs.nixlore.dev>
References: <47973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47973#issuecomment-427592139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47973&attempt_id=74a24df1-a862-4f48-8e7b-97ca4f5cd2e9)

The following builds were skipped because they don't evaluate on aarch64-linux: resilio-sync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
