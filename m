From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: Fix configure invocation
Date: Sat, 24 Feb 2018 08:58:36 +0000
Message-ID: <35442.c368213023@nixpkgs.nixlore.dev>
In-Reply-To: <35442@nixpkgs.nixlore.dev>
References: <35442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35442#issuecomment-368213023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35442&attempt_id=728662dc-cd0a-4887-a265-c3ef84b9cee9)

Partial log (click to expand)
```
 PASS   reindex detects removal of all files
 PASS   reindex preserves properties

Notmuch test suite complete.
955/960 tests passed.
4 broken tests failed as expected.
1 test failed.
make: *** [test/Makefile.local:71: test] Error 1
builder for '/nix/store/bcai63zwbz18rcvcca56kslrkyq6zcp6-notmuch-0.26.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/bcai63zwbz18rcvcca56kslrkyq6zcp6-notmuch-0.26.drv' failed
```
