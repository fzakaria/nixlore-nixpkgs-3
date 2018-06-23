From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_{38,39}: unconditionally set triples, not just w/musl
Date: Sat, 23 Jun 2018 22:59:28 +0000
Message-ID: <42463.c399715935@nixpkgs.nixlore.dev>
In-Reply-To: <42463@nixpkgs.nixlore.dev>
References: <42463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42463#issuecomment-399715935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42463&attempt_id=8bf58bd5-14d5-4063-b4f6-666a15513f9b)

Attempted: tests.cc-wrapper-libcxx-39, tests.cc-wrapper-clang-39

Partial log (click to expand)
```
Selected multilib: .;@m64
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
/nix/store/m58wwvfkcz2iapfdm1764mcj6ad0nap5-cc-wrapper-test
/nix/store/qcahmamwkzidc98vj73ibys42w8p4w8b-cc-wrapper-test
```
