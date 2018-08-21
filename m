From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-circle: 18-02-16 -> 18.08.17
Date: Tue, 21 Aug 2018 00:41:03 +0000
Message-ID: <45388.c414510381@nixpkgs.nixlore.dev>
In-Reply-To: <45388@nixpkgs.nixlore.dev>
References: <45388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45388#issuecomment-414510381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45388&attempt_id=cf7d4db2-615b-4127-9231-4ba97cd053f3)

The following builds were skipped because they don't evaluate on x86_64-darwin: numix-icon-theme-circle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
