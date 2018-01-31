From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs master breaks nixops
Date: Wed, 31 Jan 2018 00:32:44 +0000
Message-ID: <34253.c361782722@nixpkgs.nixlore.dev>
In-Reply-To: <34253@nixpkgs.nixlore.dev>
References: <34253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34253#issuecomment-361782722
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the current master of nixops seems to work as verified by `__red__` on IRC.

I can't update `nixopsUnstable` because the nixops tarball hasn't been built on Hydra for a while: https://hydra.nixos.org/jobset/nixops/master#tabs-evaluations

The reason is an evaluation error: https://hydra.nixos.org/jobset/nixops/master#tabs-evaluations

Somehow I fail to reproduce that error by evaluating `release.nix` from the `nixops` repo.

@domenkozar Do you know what's going on there?
