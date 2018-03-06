From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt: init at 2016-1-17 (last official stable)
Date: Tue, 06 Mar 2018 11:13:49 +0000
Message-ID: <36343.c370748048@nixpkgs.nixlore.dev>
In-Reply-To: <36343@nixpkgs.nixlore.dev>
References: <36343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36343#issuecomment-370748048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36343&attempt_id=ce9b0843-9257-4521-ab28-856c2e90c49b)

Partial log (click to expand)
```
Package ‘soulseekqt-2016-1-17’ in /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/pkgs/applications/networking/p2p/soulseekqt/default.nix:50 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
