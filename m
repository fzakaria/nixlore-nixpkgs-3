From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 3.12.0.1317 -> 3.13.3.1365
Date: Fri, 09 Mar 2018 05:26:00 +0000
Message-ID: <36605.c371717234@nixpkgs.nixlore.dev>
In-Reply-To: <36605@nixpkgs.nixlore.dev>
References: <36605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36605#issuecomment-371717234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36605&attempt_id=f85f8d40-5f8e-4d3b-a28e-b9494b1d3618)

Partial log (click to expand)
```
Package ‘libdigidocpp-3.13.3.1365’ in /Users/graham/nix-borg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/libraries/libdigidocpp/default.nix:25 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
