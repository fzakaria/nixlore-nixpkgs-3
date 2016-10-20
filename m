From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Thu, 20 Oct 2016 15:38:37 +0000
Message-ID: <19457.c255142939@nixpkgs.nixlore.dev>
In-Reply-To: <19457@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#issuecomment-255142939
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to merge this but when I check out this PR, it does not build:

```
Verifying
Writing ./stdlib.o
Linking ./stdlib
make: *** [Makefile:620: test-ci] Illegal instruction
builder for ‘/nix/store/r8y6sg3wg4bm1mwjq4gnk6z1n6hdy9qw-ponyc-0.5.1.drv’ failed with exit code 2
error: build of ‘/nix/store/r8y6sg3wg4bm1mwjq4gnk6z1n6hdy9qw-ponyc-0.5.1.drv’ failed
exit 100
```
