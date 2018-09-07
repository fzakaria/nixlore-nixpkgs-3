From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.5 -> 8.0.6
Date: Fri, 07 Sep 2018 04:43:16 +0000
Message-ID: <46277.c419320903@nixpkgs.nixlore.dev>
In-Reply-To: <46277@nixpkgs.nixlore.dev>
References: <46277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46277#issuecomment-419320903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46277&attempt_id=9881d6eb-3c8f-467d-a30e-f2ae8ade0fc7)

The following builds were skipped because they don't evaluate on x86_64-darwin: groonga

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
