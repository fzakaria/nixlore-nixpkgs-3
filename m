From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Wed, 07 Mar 2018 04:45:19 +0000
Message-ID: <34250.c371021367@nixpkgs.nixlore.dev>
In-Reply-To: <34250@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#issuecomment-371021367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34250&attempt_id=1cfbbb00-6000-4610-a786-7dc5d21ab04a)

Partial log (click to expand)
```
Package ‘sensu-check-wmiplus-1.63’ in /var/lib/gc-of-borg/nix-test-rs-11/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-11/pkgs/servers/monitoring/sensu/checks/wmiplus.nix:78 is not supported on ‘aarch64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
