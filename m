From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.lwt_log: init at 1.0.0
Date: Thu, 12 Jul 2018 21:50:41 +0000
Message-ID: <43440.c404662088@nixpkgs.nixlore.dev>
In-Reply-To: <43440@nixpkgs.nixlore.dev>
References: <43440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43440#issuecomment-404662088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43440&attempt_id=e7f91187-f86e-4cb7-b3b9-c850e70f8281)

The following builds were skipped because they don't evaluate on aarch64-linux: flow

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
