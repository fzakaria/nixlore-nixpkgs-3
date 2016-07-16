From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional binary caches for unusual flags
Date: Sat, 16 Jul 2016 10:52:36 +0000
Message-ID: <16190.c233124937@nixpkgs.nixlore.dev>
In-Reply-To: <16190@nixpkgs.nixlore.dev>
References: <16190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16190#issuecomment-233124937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there just need ability to upload those packages to some cloud storage like Arch's AUR repository.

We might best add a P2P service and substituter, e.g. via IPFS https://github.com/NixOS/nix/issues/859. It would likely need a substantial amount of work, unfortunately.
