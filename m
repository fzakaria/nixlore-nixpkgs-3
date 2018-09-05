From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 05 Sep 2018 00:45:34 +0000
Message-ID: <45708.c418562505@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-418562505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=17838ffd-dc49-47d4-a82d-b49bf7bf9e3b)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1i9lf1ybazqygnhh0dvhdk4yqshrwjw2-boehm-gc-7.6.8-dev
patching script interpreter paths in /nix/store/1i9lf1ybazqygnhh0dvhdk4yqshrwjw2-boehm-gc-7.6.8-dev
checking for references to /build in /nix/store/1i9lf1ybazqygnhh0dvhdk4yqshrwjw2-boehm-gc-7.6.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5zv8by6brdi8wdzf2kw62a23pgzcj8xv-boehm-gc-7.6.8-doc
patching script interpreter paths in /nix/store/5zv8by6brdi8wdzf2kw62a23pgzcj8xv-boehm-gc-7.6.8-doc
checking for references to /build in /nix/store/5zv8by6brdi8wdzf2kw62a23pgzcj8xv-boehm-gc-7.6.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/b52kgbkxm7q2dr6jhx8az9cc719ddbbb-boehm-gc-7.6.8-debug
patching script interpreter paths in /nix/store/b52kgbkxm7q2dr6jhx8az9cc719ddbbb-boehm-gc-7.6.8-debug
checking for references to /build in /nix/store/b52kgbkxm7q2dr6jhx8az9cc719ddbbb-boehm-gc-7.6.8-debug...
/nix/store/6za027wzxw2v5fay701vqinrr2y8hy4m-boehm-gc-7.6.8
```
