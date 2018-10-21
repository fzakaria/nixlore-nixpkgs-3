From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Sun, 21 Oct 2018 23:08:34 +0000
Message-ID: <48803.c431712374@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-431712374
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 21 Oct 2018 15:43:08 -0700, Matthew Bauer <notifications@github.com> wrote:
> ###### Motivation for this change
>
> This uses the cross compilation infrastructure to build a statically linked Musl-based package set. Some basic things seem to build okay... Working on getting things working as much as possible.
>
> /cc @nh2 @dtzWill
> You can view, comment on, or merge this pull request online at:

Big :+1: from me! At least in terms of the high-level goal.

Nothing against specifics :grin: but won't be able to look at them
properly for at least a few weeks :( so can't necessarily vouch
for them either hehe.

Apologies, will look through this eagerly as soon as I'm able!

:<3:

>
>   https://github.com/NixOS/nixpkgs/pull/48803
>
> -- Commit Summary --
>
>   * Add crossOverlays
>   * Cleanup stdenv adapters
>   * Cleanup static overlay
>   * Use musl by default for pkgsStatic
>
> -- File Changes --
>
>     M pkgs/stdenv/adapters.nix (10)
>     M pkgs/stdenv/cross/default.nix (17)
>     M pkgs/stdenv/darwin/default.nix (4)
>     M pkgs/stdenv/default.nix (4)
>     M pkgs/stdenv/linux/default.nix (2)
>     M pkgs/top-level/default.nix (4)
>     M pkgs/top-level/stage.nix (18)
>     A pkgs/top-level/static.nix (50)
>
> -- Patch Links --
>
> https://github.com/NixOS/nixpkgs/pull/48803.patch
> https://github.com/NixOS/nixpkgs/pull/48803.diff
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/48803
Non-text part: text/html
