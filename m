From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fixes
Date: Fri, 09 Mar 2018 18:29:10 +0000
Message-ID: <36581.c371903937@nixpkgs.nixlore.dev>
In-Reply-To: <36581@nixpkgs.nixlore.dev>
References: <36581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36581#issuecomment-371903937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36581&attempt_id=07829fde-6b90-4042-9eee-46f0480f282b)

Partial log (click to expand)
```
Package ‘shell_cmds-osx-10.11.6’ in /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-1-gustav.ewr1.nix.ci/pkgs/os-specific/darwin/apple-source-releases/default.nix:147 is not supported on ‘x86_64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
