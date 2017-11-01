From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hashcat4
Date: Wed, 01 Nov 2017 21:30:44 +0000
Message-ID: <31100.r73625755@nixpkgs.nixlore.dev>
In-Reply-To: <31100@nixpkgs.nixlore.dev>
References: <31100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31100#pullrequestreview-73625755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For system: x86_64-linux

```
error: Package ‘intel-ocl-5.0-63503’ in /var/lib/gc-of-borg/.nix-test/builder-38dca4e3aa6bca43ea96d2fcc04e8229-31100/pkgs/os-specific/linux/intel-ocl/default.nix:67 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
