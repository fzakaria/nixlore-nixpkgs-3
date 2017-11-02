From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 1.5.0 -> 2.0.0
Date: Thu, 02 Nov 2017 17:45:41 +0000
Message-ID: <31141.r73880468@nixpkgs.nixlore.dev>
In-Reply-To: <31141@nixpkgs.nixlore.dev>
References: <31141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31141#pullrequestreview-73880468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For system: x86_64-linux

```
error: Package ‘terminal-notifier-2.0.0’ in /var/lib/gc-of-borg/.nix-test/builder-38dca4e3aa6bca43ea96d2fcc04e8229-31141/pkgs/applications/misc/terminal-notifier/default.nix:4 is not supported on ‘x86_64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
