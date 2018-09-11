From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Tue, 11 Sep 2018 15:11:45 +0000
Message-ID: <45644.c420309305@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420309305
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put `doCheck = false` to `eth-utils` and `eth-typing` as they don't have unit tests in the PyPI release tarball. I reported these upstream: https://github.com/ethereum/eth-utils/issues/130 and https://github.com/ethereum/eth-typing/issues/8.

I enabled tests for `eth-hash`, but that required some tweaking.
