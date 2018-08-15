From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastcache: init at 1.0.2
Date: Wed, 15 Aug 2018 04:25:11 +0000
Message-ID: <45048.c413090621@nixpkgs.nixlore.dev>
In-Reply-To: <45048@nixpkgs.nixlore.dev>
References: <45048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45048#issuecomment-413090621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45048&attempt_id=c42f30de-b1b9-41a2-82a5-47e07ad27b94)

Attempted: python2Packages.fastcache, python3Packages.fastcache

Partial log (click to expand)
```
test_lru_with_maxsize_none (fastcache.tests.test_functools.TestLRU) ... ok
test_lru_with_types (fastcache.tests.test_functools.TestLRU) ... ok
test_need_for_rlock (fastcache.tests.test_functools.TestLRU) ... ok

----------------------------------------------------------------------
Ran 9 tests in 6.710s

OK
/nix/store/jln6lcajvqn0s2ksdwjsg491y0z1mblh-python2.7-fastcache-1.0.2
/nix/store/7b7zbc3yxxkmrpdaxnky4zbays2cx3pi-python3.6-fastcache-1.0.2
```
