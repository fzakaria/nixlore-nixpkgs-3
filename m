From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 1.14.0 -> 2.0.2
Date: Tue, 24 Jul 2018 16:46:07 +0000
Message-ID: <43971.c407474098@nixpkgs.nixlore.dev>
In-Reply-To: <43971@nixpkgs.nixlore.dev>
References: <43971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43971#issuecomment-407474098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43971&attempt_id=caa06989-62c7-417f-b563-baad2094fb83)

The following builds were skipped because they don't evaluate on aarch64-linux: pakcs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
