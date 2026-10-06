From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Tue, 06 Oct 2026 14:06:23 +0000
Message-ID: <560645.r5428400758@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#pullrequestreview-5428400758
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006140623.2h8j9awyS2hi8jRsanpRZRl0ienr_2TYeA5-0nBdtgg@z>

Changes requested.

I did review to the best of my ability (which isn't saying much).
Primarily the one commit needs to be dropped since it is no longer needed on *staging* (the way it's merged reenables tests for some platforms on which they are broken).

I do not have access to a RISC-V machine, so I can't actually test any of this on hardware, and I'll have to rely on other people's word that it does indeed build (and run).

Other than that it seems to largely be about other packages, and the general best practices of RISC-V in *nixpkgs* which I am not an expert on, to put it lightly.
So for changes to other packages it'd be good to either get the respective maintainers to also sign off on this, or to split the PR out into several smaller ones for the individual changes.

Other than the comments I left I'm generally fine with the changes though.
