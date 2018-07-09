From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: backport fix for CVE-2018-1000168 [18.03]
Date: Mon, 09 Jul 2018 23:14:13 +0000
Message-ID: <42888.c403648735@nixpkgs.nixlore.dev>
In-Reply-To: <42888@nixpkgs.nixlore.dev>
References: <42888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42888#issuecomment-403648735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42888&attempt_id=5ffea2e3-290f-420b-928a-2a27bd4afb1e)

Attempted: nghttp2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ycnwhw7pfqzpcnp91l0nw8zyyma5hf7k-nghttp2-1.24.0-bin
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wc5fnqi58pvmzsy2gsaf5i5bz5s8glyf-nghttp2-1.24.0
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pwj7w79qx13bk9f77aznb6s1xaqd843-nghttp2-1.24.0-dev/lib
patching script interpreter paths in /nix/store/6pwj7w79qx13bk9f77aznb6s1xaqd843-nghttp2-1.24.0-dev
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q27kkqwxlj0qy0hkv0g1j1g5mr7vcz22-nghttp2-1.24.0-lib/lib
patching script interpreter paths in /nix/store/q27kkqwxlj0qy0hkv0g1j1g5mr7vcz22-nghttp2-1.24.0-lib
/nix/store/ycnwhw7pfqzpcnp91l0nw8zyyma5hf7k-nghttp2-1.24.0-bin
```
