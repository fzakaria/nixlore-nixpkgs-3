From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidplayfp: 1.4.3 -> 1.4.4
Date: Sat, 21 Jul 2018 20:29:13 +0000
Message-ID: <43908.c406821696@nixpkgs.nixlore.dev>
In-Reply-To: <43908@nixpkgs.nixlore.dev>
References: <43908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43908#issuecomment-406821696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43908&attempt_id=a86d5b1b-92d6-44ea-bff3-ff088ee6c903)

The following builds were skipped because they don't evaluate on x86_64-darwin: sidplayfp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
