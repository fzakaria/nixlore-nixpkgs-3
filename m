From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: drop headless patch that no longer applies, fixed upstream
Date: Thu, 08 Mar 2018 00:41:57 +0000
Message-ID: <36466.c371337348@nixpkgs.nixlore.dev>
In-Reply-To: <36466@nixpkgs.nixlore.dev>
References: <36466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36466#issuecomment-371337348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36466&attempt_id=66dfaaa0-abce-4f38-99b2-1f98120ad9a5)

Partial log (click to expand)
```
Package ‘virtualbox-5.2.6’ in /var/lib/gc-of-borg/nix-test-rs-9/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-9/pkgs/applications/virtualization/virtualbox/default.nix:206 is not supported on ‘aarch64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
