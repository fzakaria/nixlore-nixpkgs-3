From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: 3.0.2816 -> 3.2.2840
Date: Tue, 03 Jul 2018 22:39:18 +0000
Message-ID: <42943.c402312013@nixpkgs.nixlore.dev>
In-Reply-To: <42943@nixpkgs.nixlore.dev>
References: <42943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42943#issuecomment-402312013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42943&attempt_id=3a2a49c5-3f55-4838-9530-9db1482ebcac)

The following builds were skipped because they don't evaluate on aarch64-linux: wire-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
