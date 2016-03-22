From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libibverbs: added mlx4 and mthca userspace driver plugins
Date: Tue, 22 Mar 2016 11:48:55 +0000
Message-ID: <13968.c199776556@nixpkgs.nixlore.dev>
In-Reply-To: <13968@nixpkgs.nixlore.dev>
References: <13968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13968#issuecomment-199776556
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superficially, this looks ok to me, but I can't test it nor do I know anything about the software. Is it possible for you to use `nox` yourself and build this package and all reverse dependencies in a sandboxed environment (skipping accelio)? See https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/travis-nox-review-pr.sh for what travis actually does.
