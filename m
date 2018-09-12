From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 12 Sep 2018 05:32:02 +0000
Message-ID: <45644.c420517413@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420517413
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream of `eth-utils` and `eth-typing` doesn't want to include tests in PyPI release tarball so I'll modify the package definitions to use GitHub sources so they can be tested.
