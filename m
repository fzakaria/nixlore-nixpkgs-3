From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.12 -> 0.23.13
Date: Sat, 18 Aug 2018 10:39:48 +0000
Message-ID: <45174.c414048832@nixpkgs.nixlore.dev>
In-Reply-To: <45174@nixpkgs.nixlore.dev>
References: <45174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45174#issuecomment-414048832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45174&attempt_id=2178fce3-58a7-4f1d-8ac4-7f5df6877baf)

Attempted: p11-kit

Partial log (click to expand)
```
/nix/store/yzciiglwnjdq0zwj1xarxmprhqdldwai-p11-kit-0.23.13/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yzciiglwnjdq0zwj1xarxmprhqdldwai-p11-kit-0.23.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev
shrinking /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev/bin/trust
shrinking /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev/bin/p11-kit
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev/lib  /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev/bin
patching script interpreter paths in /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev
checking for references to /build in /nix/store/kjnmw68mdxbvwxb3nr82q9ki65p02qnn-p11-kit-0.23.13-dev...
/nix/store/yzciiglwnjdq0zwj1xarxmprhqdldwai-p11-kit-0.23.13
```
