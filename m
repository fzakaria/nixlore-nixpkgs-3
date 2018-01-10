From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20171117 -> 20170108 (should fix CVE-2017-5715 (Spectre))
Date: Wed, 10 Jan 2018 02:26:17 +0000
Message-ID: <33684.r87717691@nixpkgs.nixlore.dev>
In-Reply-To: <33684@nixpkgs.nixlore.dev>
References: <33684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33684#pullrequestreview-87717691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
Package ‘microcode-intel-20180108’ in /nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ankhers-mbp/pkgs/os-specific/linux/microcode/intel.nix:29 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
