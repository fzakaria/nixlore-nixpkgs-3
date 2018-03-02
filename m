From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.3.4 -> 1.5.0
Date: Fri, 02 Mar 2018 02:53:55 +0000
Message-ID: <35935.c369804548@nixpkgs.nixlore.dev>
In-Reply-To: <35935@nixpkgs.nixlore.dev>
References: <35935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35935#issuecomment-369804548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35935&attempt_id=de10267c-ed8d-41d4-a88c-b68e61ae000e)

Partial log (click to expand)
```
Package ‘ring-daemon-2017-07-11’ in /var/lib/gc-of-borg/nix-test-rs-8/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-8/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix:137 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
