From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: 1.10.0 -> 1.11.0
Date: Wed, 18 Jul 2018 11:45:44 +0000
Message-ID: <43715.c405902979@nixpkgs.nixlore.dev>
In-Reply-To: <43715@nixpkgs.nixlore.dev>
References: <43715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43715#issuecomment-405902979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43715&attempt_id=6491b8d1-1228-4910-b210-9aea06b142fc)

The following builds were skipped because they don't evaluate on x86_64-darwin: f2fs-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
