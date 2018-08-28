From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex: lost support for s3 remotes
Date: Tue, 28 Aug 2018 15:21:55 +0000
Message-ID: <45686.c416628418@nixpkgs.nixlore.dev>
In-Reply-To: <45686@nixpkgs.nixlore.dev>
References: <45686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45686#issuecomment-416628418
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

S3 support has been disabled intentionally in https://github.com/NixOS/cabal2nix/commit/4702a5058f0a70fa910a3c9407ad18dbba370fe5 because we cannot compile `git-annex` with that feature enabled. If I recall it correctly, then the problem was that recent versions of `aws` conflict with all kinds of other dependencies from the `conduit` ecosystem. I'm not entirely sure, though, it's been a while.
