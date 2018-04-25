From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.16.3 -> 2.17.0, again, installCheck
Date: Wed, 25 Apr 2018 02:02:50 +0000
Message-ID: <39461.c384137647@nixpkgs.nixlore.dev>
In-Reply-To: <39461@nixpkgs.nixlore.dev>
References: <39461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39461#issuecomment-384137647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39461&attempt_id=057d138b-f633-40fa-8220-f4b1fe0a183e)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=801, Tests=18583, 201 wallclock secs (83.98 usr 17.28 sys + 2733.11 cusr 7267.83 csys = 10102.20 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.0/t'
make[1]: Leaving directory '/build/git-2.17.0/t'
/nix/store/23v6j66d6al5yqqqch5fvp6kr43q3lfa-git-2.17.0
```
