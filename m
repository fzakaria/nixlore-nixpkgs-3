From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-calc: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 05:02:25 +0000
Message-ID: <43174.c403262712@nixpkgs.nixlore.dev>
In-Reply-To: <43174@nixpkgs.nixlore.dev>
References: <43174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43174#issuecomment-403262712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43174&attempt_id=750ee68e-3b8c-49ba-8109-3c17235b4bcf)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-calc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
