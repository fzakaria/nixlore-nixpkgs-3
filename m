From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard-tools: 2.18.1 -> 2.18.2
Date: Fri, 20 Apr 2018 07:54:57 +0000
Message-ID: <39197.c383014815@nixpkgs.nixlore.dev>
In-Reply-To: <39197@nixpkgs.nixlore.dev>
References: <39197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39197#issuecomment-383014815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39197&attempt_id=ee2a6438-0b55-4647-9fa3-4794b33f876a)

The following builds were skipped because they don't evaluate on aarch64-linux: picard-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
