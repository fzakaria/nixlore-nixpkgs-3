From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: simplify a bit using shadowing
Date: Wed, 08 Aug 2018 20:47:02 +0000
Message-ID: <44517.c411546677@nixpkgs.nixlore.dev>
In-Reply-To: <44517@nixpkgs.nixlore.dev>
References: <44517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44517#issuecomment-411546677
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

Ah, I see, I don't have commit access, though, so "merge myself" can't happen and, unless specified otherwise, I build all the things I PR on top of "notchb" branch of SLNOS ("Nixpkgs/NixOS That Could Have Been", i.e. mostly Nixpkgs-NixOS-compatible SLNOS) before rebasing/picking to nixpkgs, so I expect them to be working as-is most of the time (things do get out of sync sometimes, though, but then there's OfBorg for the rescue), but being explicit about expectations wouldn't hurt, I agree. I'll try to come up with some way to document those starting from the next PR.
