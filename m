From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.3.4 -> 3.4.0
Date: Fri, 01 Jun 2018 10:15:45 +0000
Message-ID: <41338.c393837892@nixpkgs.nixlore.dev>
In-Reply-To: <41338@nixpkgs.nixlore.dev>
References: <41338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41338#issuecomment-393837892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41338&attempt_id=ae7f170b-b925-46b8-aa75-9136f9ade137)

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
