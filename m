From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.6 -> 0.23.0
Date: Mon, 11 Jun 2018 13:03:10 +0000
Message-ID: <41833.c396235648@nixpkgs.nixlore.dev>
In-Reply-To: <41833@nixpkgs.nixlore.dev>
References: <41833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41833#issuecomment-396235648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41833&attempt_id=490997fb-7c4d-42d3-ba82-e001062a6cc3)

The following builds were skipped because they don't evaluate on aarch64-linux: ponyc, ponyc-stable

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `ponyc-stable' because:
error: attribute 'ponyc-stable' in selection path 'ponyc-stable' not found

```
