From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic kernel tests
Date: Tue, 05 Sep 2017 16:18:35 +0000
Message-ID: <28988.rc137037663@nixpkgs.nixlore.dev>
In-Reply-To: <28988.rc137027595@nixpkgs.nixlore.dev>
References: <28988@nixpkgs.nixlore.dev> <28988.rc137027595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28988#discussion_r137037663
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -91,6 +91,9 @@ in rec {
>          (all nixos.tests.keymap.neo)
>          (all nixos.tests.keymap.qwertz)
>          (all nixos.tests.plasma5)
> +        (all nixos.tests.kernel-copperhead)

Fixed in 52341c03e80a594f49ddeaf86e78da6e834c6bb7
