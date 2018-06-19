From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.0 -> 3.4.1
Date: Tue, 19 Jun 2018 12:29:54 +0000
Message-ID: <42228.c398381645@nixpkgs.nixlore.dev>
In-Reply-To: <42228@nixpkgs.nixlore.dev>
References: <42228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42228#issuecomment-398381645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42228&attempt_id=b6f4817f-12a9-40c2-b84a-b9bee113dcdf)

The following builds were skipped because they don't evaluate on aarch64-linux: neo4j

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
