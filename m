From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Fri, 12 May 2017 08:46:56 +0000
Message-ID: <19926.c301020601@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-301020601
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also needed to build Haskell packages on `armv7l` and `aarch64`, as those architectures do not have a binary GHC for 7.4.2. (In fact, `armv7l` doesn't appear to have a binary dist from haskell.org until 7.10.3, and `aarch64` doesn't have one at all. Perhaps a Debian `.deb` could be used instead. https://packages.debian.org/search?keywords=ghc)
