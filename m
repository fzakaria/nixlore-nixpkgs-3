From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 18:30:58 +0000
Message-ID: <80036.rc379041788@nixpkgs.nixlore.dev>
In-Reply-To: <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev> <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#discussion_r379041788
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -97,11 +97,11 @@ in rec {
>          (all nixos.tests.ipv6)
>          (all nixos.tests.i3wm)
>          (except ["aarch64-linux"] nixos.tests.keymap.azerty)

azerty was commented before I re-added these https://github.com/NixOS/nixpkgs/commit/bf49181373643d3e2df1a06cb6e1efde1a2dec3e#diff-0f15ebe03b218d11d461288a9b051eeb
