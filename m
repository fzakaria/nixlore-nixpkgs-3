From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastcache: init at 1.0.2
Date: Wed, 15 Aug 2018 04:25:11 +0000
Message-ID: <45048.c413090623@nixpkgs.nixlore.dev>
In-Reply-To: <45048@nixpkgs.nixlore.dev>
References: <45048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45048#issuecomment-413090623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45048&attempt_id=f8827706-e994-47d9-9939-9077bf3792e0)

Attempted: python2Packages.fastcache, python3Packages.fastcache

Partial log (click to expand)
```
test_lru_with_maxsize_none (fastcache.tests.test_functools.TestLRU) ... ok
test_lru_with_types (fastcache.tests.test_functools.TestLRU) ... ok
test_need_for_rlock (fastcache.tests.test_functools.TestLRU) ... ok

----------------------------------------------------------------------
Ran 9 tests in 48.242s

OK
/nix/store/j9zm00dka6x858bxdksqz1j56k5klvka-python2.7-fastcache-1.0.2
/nix/store/gb314saypk40708d9cmpsngd8j7az83a-python3.6-fastcache-1.0.2
```
