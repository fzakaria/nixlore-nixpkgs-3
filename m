From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmsh: 4.0.2 -> 4.0.4
Date: Wed, 14 Nov 2018 11:45:43 +0000
Message-ID: <50101.c438634858@nixpkgs.nixlore.dev>
In-Reply-To: <50101@nixpkgs.nixlore.dev>
References: <50101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50101#issuecomment-438634858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50101&attempt_id=8e24ac7a-e1b0-46e2-a4d5-4fc9d10b68cd)

The following builds were skipped because they don't evaluate on aarch64-linux: gmsh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
