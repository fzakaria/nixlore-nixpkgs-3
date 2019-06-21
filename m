From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 shouldn't import profiles/installation-device.nix
Date: Fri, 21 Jun 2019 00:14:19 +0000
Message-ID: <63576.c504242833@nixpkgs.nixlore.dev>
In-Reply-To: <63576@nixpkgs.nixlore.dev>
References: <63576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63576#issuecomment-504242833
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`nixos-generate-config` seems sufficient](https://github.com/NixOS/nixpkgs/blob/e0a1c8f003e294cc096de3cd3a0bc52c28204d32/nixos/modules/installer/tools/nixos-generate-config.pl#L589-L595).

The [manual is mentioned in the helpLine](https://github.com/NixOS/nixpkgs/blob/282041fb7b2cc0fcc031cedfd66b2fbf880fa6ee/nixos/modules/misc/documentation.nix#L204-L207) just as [is the fact that the root account has an empty password](https://github.com/NixOS/nixpkgs/blob/282041fb7b2cc0fcc031cedfd66b2fbf880fa6ee/nixos/modules/profiles/installation-device.nix#L41-L48).

Looks like we're not far off :).
