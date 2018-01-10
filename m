From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Wed, 10 Jan 2018 04:03:34 +0000
Message-ID: <26799.c356493727@nixpkgs.nixlore.dev>
In-Reply-To: <26799@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#issuecomment-356493727
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK! This is all ready, possibly excepting merging https://phabricator.haskell.org/D4287 if the link we use right now https://github.com/NixOS/nixpkgs/pull/26799/commits/4283aa1e4368d31186adf21a8400862a682ec8a8 is too ephemeral.

Either way, it would be good for this to be reviewed again now: @bgamari and I should be able to deal with that backport swiftly. @dhess In particular, I hope I've kept your arm64 native builds working fine.
