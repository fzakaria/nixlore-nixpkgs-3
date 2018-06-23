From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm4: unconditionally set triples, not just on musl.
Date: Sat, 23 Jun 2018 21:05:45 +0000
Message-ID: <42456.c399710641@nixpkgs.nixlore.dev>
In-Reply-To: <42456@nixpkgs.nixlore.dev>
References: <42456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42456#issuecomment-399710641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42456&attempt_id=8f2499f8-9387-4660-84b9-7747813cd6f3)

Attempted: tests.cc-wrapper-libcxx-4, tests.cc-wrapper-clang-4

Partial log (click to expand)
```
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
/nix/store/332ym6qw5m16chkpk2gshwjq85bk39gb-cc-wrapper-test
/nix/store/6mkzrlgq9bipvixx3p6q4k5p4ibqmcxj-cc-wrapper-test
```
