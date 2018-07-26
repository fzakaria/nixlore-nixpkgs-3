From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Thu, 26 Jul 2018 20:55:59 +0000
Message-ID: <44137.c408232399@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408232399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=0f325824-cdf9-4293-966d-b517b3f18a95)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3/include/git2/annotated_commit.h
-- Installing: /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3
shrinking /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3/lib/libgit2.so.0.27.3
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3/lib
patching script interpreter paths in /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3
checking for references to /build in /nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3...
/nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3
```
