From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theme-jade1: 3.2 -> 3.3
Date: Wed, 04 Jul 2018 21:59:06 +0000
Message-ID: <43038.c402564614@nixpkgs.nixlore.dev>
In-Reply-To: <43038@nixpkgs.nixlore.dev>
References: <43038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43038#issuecomment-402564614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43038&attempt_id=5ac3d43c-af22-46d3-9283-fda10c3c1889)

The following builds were skipped because they don't evaluate on x86_64-darwin: theme-jade1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
