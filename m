From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.namecoin: nc0.13.0rc1 -> nc0.15.99-name-tab-beta2
Date: Sat, 10 Mar 2018 11:40:50 +0000
Message-ID: <36548.c372023510@nixpkgs.nixlore.dev>
In-Reply-To: <36548@nixpkgs.nixlore.dev>
References: <36548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36548#issuecomment-372023510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36548&attempt_id=7ad4460c-2838-465b-9d64-ebf3da499a69)

Partial log (click to expand)
```
Package ‘namecoin-nc0.15.99-name-tab-beta2’ in /Users/graham/nix-borg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/applications/altcoins/namecoin.nix:39 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
