From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add common packages to Nixpkgs
Date: Tue, 30 Apr 2019 13:10:34 +0000
Message-ID: <60005.c487945856@nixpkgs.nixlore.dev>
In-Reply-To: <60005@nixpkgs.nixlore.dev>
References: <60005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60005#issuecomment-487945856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're to expand the list of packages significantly, we perhaps finally need some way of distinguishing well-maintained packages from the rest &ndash; perhaps package tiers in spirit similar to [the platform RFC](https://github.com/NixOS/rfcs/pull/46).

EDIT: now we mainly have the ["tested" job](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents) (and ["unstable" job](https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents)), in this sense.
