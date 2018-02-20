From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman : 5.5.2 -> 5.5.3
Date: Tue, 20 Feb 2018 06:56:41 +0000
Message-ID: <35201.c366883962@nixpkgs.nixlore.dev>
In-Reply-To: <35201@nixpkgs.nixlore.dev>
References: <35201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35201#issuecomment-366883962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35201&attempt_id=cd6ebb13-9e0e-4b3c-8506-fc0f22c366ed)

Partial log (click to expand)
```
Package ‘postman-5.5.3’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/web/postman/default.nix:91 has an unfree license (‘postman’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
