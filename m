From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/aiohttp: disable test on 32bit platforms
Date: Tue, 18 Feb 2020 01:11:33 +0000
Message-ID: <80388.c587227979@nixpkgs.nixlore.dev>
In-Reply-To: <80388@nixpkgs.nixlore.dev>
References: <80388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80388#issuecomment-587227979
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build ./nixpkgs/ -A pkgsi686Linux.nixosTests.login && echo passed
...
(8.01 seconds)
(8.01 seconds)
(110.29 seconds)
6 out of 6 tests succeeded
test script finished in 110.29s
cleaning up
(0.00 seconds)
/nix/store/pgkk6awfw7iki4ff5bcdd53h8lhcd3xc-vm-test-run-login
passed
```
