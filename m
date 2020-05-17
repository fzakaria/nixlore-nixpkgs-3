From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sun, 17 May 2020 11:14:16 +0000
Message-ID: <86954.c629780551@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-629780551
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for a missing change c10f0a32d26832a419e294765244eb05fda650a9

Note Python's cffi's tests fail with this bump.
- https://hydra.nixos.org/build/118923568
- cffi repo https://foss.heptapod.net/pypy/cffi/
