From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.5 -> 3.4.6
Date: Fri, 07 Sep 2018 00:33:40 +0000
Message-ID: <46244.c419283667@nixpkgs.nixlore.dev>
In-Reply-To: <46244@nixpkgs.nixlore.dev>
References: <46244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46244#issuecomment-419283667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46244&attempt_id=618d862a-ad7c-4a61-8b3b-cbf341321092)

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
