From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Fri, 17 Aug 2018 10:51:59 +0000
Message-ID: <44107.c413829567@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-413829567
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat

By that logic nothing should be changed unless it has some deep technical reason. Personally, I think order > chaos, nixpkgs has enough of chaos already, since option naming influences documentation directly I think saner option names are a must.

@dezgeg

> through the RFC process

Yay! RFC Bingo!

Let me remind you that there's not a single one accepted technical RFC, and RFC's get less reviewers on average than similarly long-standing PRs.

If you search stalled and closed PRs with "RFC" text in them you'll find that there's like a whole lot of very cool ones. (I often feel that I just need to bite the bullet and cleanup and publish SLNOS branch that adopts them, but then I get lazy.)

> ... reverts seem to be the only counter to this current trend where anybody can break existing stuff ...

Right. But does that actually happen? Do those people really break stuff intentionally? Did _the PR in question_ break anything? I don't think so.
