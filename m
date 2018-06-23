From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_{38,39}: unconditionally set triples, not just w/musl
Date: Sat, 23 Jun 2018 23:11:59 +0000
Message-ID: <42463.c399716747@nixpkgs.nixlore.dev>
In-Reply-To: <42463@nixpkgs.nixlore.dev>
References: <42463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42463#issuecomment-399716747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42463&attempt_id=61c72698-a120-409a-9957-c5169f797d36)

Attempted: tests.cc-wrapper-libcxx-39, tests.cc-wrapper-clang-39

Partial log (click to expand)
```
Found candidate GCC installation: /nix/store/imfm3gk3qchmyv7684pjpm8irvkdrrkk-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Selected GCC installation: /nix/store/imfm3gk3qchmyv7684pjpm8irvkdrrkk-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
/nix/store/gjw0rkb1d9k8dradlcz0svpkq0m7v7vl-cc-wrapper-test
/nix/store/1m65mm7n3l8iw00gckq808asxx9vpmlv-cc-wrapper-test
```
