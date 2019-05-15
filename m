From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 15 May 2019 20:57:07 +0000
Message-ID: <50618.r238066056@nixpkgs.nixlore.dev>
In-Reply-To: <50618@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#pullrequestreview-238066056
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Things yet to address:

https://github.com/NixOS/nixpkgs/pull/50618#discussion_r280042083 , In particular you shouldn't need a static uid/gid at all, see https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488829636.

Using `literalExample`, https://github.com/NixOS/nixpkgs/pull/50618/files#r284444067

Adding a `configFile` option, https://github.com/NixOS/nixpkgs/pull/50618#discussion_r284444978
