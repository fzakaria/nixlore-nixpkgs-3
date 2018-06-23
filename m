From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm4: unconditionally set triples, not just on musl.
Date: Sat, 23 Jun 2018 21:10:16 +0000
Message-ID: <42456.c399710864@nixpkgs.nixlore.dev>
In-Reply-To: <42456@nixpkgs.nixlore.dev>
References: <42456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42456#issuecomment-399710864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42456&attempt_id=6aa3bfc0-2978-4fbc-ad0a-4b1ff1db3ccc)

Attempted: tests.cc-wrapper-libcxx-4, tests.cc-wrapper-clang-4

Partial log (click to expand)
```
Selected multilib: .;@m64
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether compiler uses NIX_LDFLAGS... ok
/nix/store/3qwxpf6x2pjxqf35d576zdy0f1vky4jk-cc-wrapper-test
/nix/store/944lp1msyv4fhxqvsbw3njkgqv1ynn07-cc-wrapper-test
```
