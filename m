From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena-fuseki: 3.7.0 -> 3.8.0
Date: Wed, 04 Jul 2018 07:12:05 +0000
Message-ID: <43004.c402385546@nixpkgs.nixlore.dev>
In-Reply-To: <43004@nixpkgs.nixlore.dev>
References: <43004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43004#issuecomment-402385546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43004&attempt_id=25c90cc8-9485-45a5-a4e7-62f5950af283)

The following builds were skipped because they don't evaluate on aarch64-linux: apache-jena-fuseki

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
