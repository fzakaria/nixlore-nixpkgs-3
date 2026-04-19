From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:42:54 +0000
Message-ID: <511229.rc3106695493@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106695493
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104254.Mc7BNgWXZ6Gm1iVgw7vpuI5mWRpxsjchh3vFWrFrBXE@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -631,34 +632,37 @@ builtins.intersectAttrs super {
> [...]
> -          pkgs.xrandr
> -          pkgs.xdummy
> -          pkgs.xterm
> -          pkgs.dbus
> -        ];
> -      testFlags = drv.testFlags or [ ] ++ [
> -        # TODO(@rvl): figure out why this doesn't work in Nixpkgs
> -        "--skip=/python-dbusmock System services/"

What happened to this?
