From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Sun, 14 Oct 2018 01:08:07 +0000
Message-ID: <48354.c429587941@nixpkgs.nixlore.dev>
In-Reply-To: <48354@nixpkgs.nixlore.dev>
References: <48354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48354#issuecomment-429587941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48354&attempt_id=8f6a94ab-4f49-41ee-bb27-cafffd642483)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2krlhqpxkxkwkcrzd9r5nljcg3kd77gz-valgrind-3.14.0-man
gzipping man pages under /nix/store/2krlhqpxkxkwkcrzd9r5nljcg3kd77gz-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/2krlhqpxkxkwkcrzd9r5nljcg3kd77gz-valgrind-3.14.0-man
checking for references to /build in /nix/store/2krlhqpxkxkwkcrzd9r5nljcg3kd77gz-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ks56riz8lfi19h9hki7n3l64ydvfzw9k-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/ks56riz8lfi19h9hki7n3l64ydvfzw9k-valgrind-3.14.0-doc
checking for references to /build in /nix/store/ks56riz8lfi19h9hki7n3l64ydvfzw9k-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/qacx676xqka876pi7704f6rl6h3lvk6s-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/qacx676xqka876pi7704f6rl6h3lvk6s-valgrind-3.14.0-debug
checking for references to /build in /nix/store/qacx676xqka876pi7704f6rl6h3lvk6s-valgrind-3.14.0-debug...
```
