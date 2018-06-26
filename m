From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: 1.1 -> 1.3
Date: Tue, 26 Jun 2018 05:31:53 +0000
Message-ID: <42589.c400183901@nixpkgs.nixlore.dev>
In-Reply-To: <42589@nixpkgs.nixlore.dev>
References: <42589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42589#issuecomment-400183901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42589&attempt_id=9990bd4c-08dc-425b-97dc-d4de07678c53)

The following builds were skipped because they don't evaluate on aarch64-linux: openmvg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
