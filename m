From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keepassrpc: v1.7.3 -> v.1.8.0
Date: Sat, 10 Nov 2018 14:48:14 +0000
Message-ID: <50072.c437588901@nixpkgs.nixlore.dev>
In-Reply-To: <50072@nixpkgs.nixlore.dev>
References: <50072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50072#issuecomment-437588901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50072&attempt_id=6e2206b3-e3a4-47e0-bfe4-a367c5c6b7e4)

The following builds were skipped because they don't evaluate on aarch64-linux: keepass-keepassrpc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
