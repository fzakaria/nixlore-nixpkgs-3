From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Sun, 12 Jan 2020 03:17:29 +0000
Message-ID: <77483.r341551828@nixpkgs.nixlore.dev>
In-Reply-To: <77483@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#pullrequestreview-341551828
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

NACK on the source change.

If we start building from the release tarball and therefore remove ```autoreconfHook``` it means that people cannot otherwise override the derivation in order to build from their own fork.

Not showing the version is of course sub-optimal but cosmetic - and entirely fixable so address that instead.
