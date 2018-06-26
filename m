From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-hackage2nix: language-puppet
Date: Tue, 26 Jun 2018 16:23:12 +0000
Message-ID: <42612.c400375264@nixpkgs.nixlore.dev>
In-Reply-To: <42612@nixpkgs.nixlore.dev>
References: <42612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42612#issuecomment-400375264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42612&attempt_id=3b7d7e0b-701f-49fc-8328-4cf23d46d17e)

Attempted: haskellPackages.language-puppet

Partial log (click to expand)
```
Randomized with seed 403001713

Finished in 0.2100 seconds
6 examples, 2 failures
Test suite simpletest: FAIL
Test suite logged to: dist/test/filecache-0.3.2-simpletest.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/hljz51n2f6jj2d8pl386i4jb4mdlrn9n-filecache-0.3.2.drv' failed with exit code 1
cannot build derivation '/nix/store/djvfpzzabi1qp15lz6laipzg5ql1z1x6-language-puppet-1.3.18.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/djvfpzzabi1qp15lz6laipzg5ql1z1x6-language-puppet-1.3.18.drv' failed
```
