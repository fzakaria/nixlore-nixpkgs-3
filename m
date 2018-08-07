From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: 17.4.1.054.0712 -> 18.2.0.183.1748
Date: Tue, 07 Aug 2018 16:19:11 +0000
Message-ID: <44624.c411115484@nixpkgs.nixlore.dev>
In-Reply-To: <44624@nixpkgs.nixlore.dev>
References: <44624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44624#issuecomment-411115484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44624&attempt_id=cc0e488a-43c4-4043-83bf-525d225f8530)

The following builds were skipped because they don't evaluate on aarch64-linux: sqldeveloper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
