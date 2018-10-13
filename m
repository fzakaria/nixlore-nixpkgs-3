From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Sat, 13 Oct 2018 10:39:56 +0000
Message-ID: <47893.c429531659@nixpkgs.nixlore.dev>
In-Reply-To: <47893@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#issuecomment-429531659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47893&attempt_id=03032b6e-b30f-4e74-8363-12094ed842ab)

Attempted: luigi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/lib  /nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/bin
patching script interpreter paths in /nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9
checking for references to /build in /nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9...
wrapping `/nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/bin/luigi'...
wrapping `/nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/bin/luigi-grep'...
wrapping `/nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/bin/luigi-deps'...
wrapping `/nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/bin/luigid'...
wrapping `/nix/store/rgp1i8mv9id2rl7fvjjc5n9jkv6yqv1r-luigi-2.7.9/bin/luigi-deps-tree'...
```
