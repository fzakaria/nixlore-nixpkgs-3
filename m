From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Fri, 18 Nov 2016 18:42:33 +0000
Message-ID: <20129.c261608432@nixpkgs.nixlore.dev>
In-Reply-To: <20129@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#issuecomment-261608432
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into some issues with this, I think the build is impure.

```
fatal: Not a git repository (or any of the parent directories): .git
--2016-11-18 18:40:18--  https://raw.githubusercontent.com/basho/bitcask/develop/priv/scripts/downgrade_bitcask.erl
Resolving raw.githubusercontent.com (raw.githubusercontent.com)... failed: Name or service not known.
wget: unable to resolve host address 'raw.githubusercontent.com'
make: *** [Makefile:29: riak_test/src/downgrade_bitcask.erl] Error 4
builder for ‘/nix/store/5ls6m2p7vv2m3hw8sy5shqysdxabqpiv-riak_cs-2.1.1.drv’ failed with exit code 2
error: build of ‘/nix/store/5ls6m2p7vv2m3hw8sy5shqysdxabqpiv-riak_cs-2.1.1.drv’ failed
```
