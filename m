From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: 2.0.34 -> 2.0.37
Date: Tue, 17 Apr 2018 06:33:24 +0000
Message-ID: <39042.c381863506@nixpkgs.nixlore.dev>
In-Reply-To: <39042@nixpkgs.nixlore.dev>
References: <39042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39042#issuecomment-381863506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39042&attempt_id=4fbaae77-b6d2-47b0-829c-0440a24df1a7)

The following builds were skipped because they don't evaluate on aarch64-linux: munin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
