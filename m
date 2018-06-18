From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-session: add wrapGAppsHook
Date: Mon, 18 Jun 2018 20:30:46 +0000
Message-ID: <42159.c398185471@nixpkgs.nixlore.dev>
In-Reply-To: <42159@nixpkgs.nixlore.dev>
References: <42159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42159#issuecomment-398185471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42159&attempt_id=5eb20769-ab09-496d-b57c-0f59ff3b3430)

The following builds were skipped because they don't evaluate on aarch64-linux: gnome3.gnome-session

Partial log (click to expand)
```
Cannot nix-instantiate `gnome3.gnome-session' because:
error: while evaluating 'callPackageWith' at /var/lib/gc-of-borg/nix-test-rs-10/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-10/lib/customisation.nix:113:35, called from /var/lib/gc-of-borg/nix-test-rs-10/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-10/pkgs/desktops/gnome-3/default.nix:145:19:
while evaluating 'makeOverridable' at /var/lib/gc-of-borg/nix-test-rs-10/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-10/lib/customisation.nix:72:24, called from /var/lib/gc-of-borg/nix-test-rs-10/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-10/lib/customisation.nix:117:8:
undefined variable 'makeWrapper' at /var/lib/gc-of-borg/nix-test-rs-10/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-10/pkgs/desktops/gnome-3/core/gnome-session/default.nix:17:35

```
