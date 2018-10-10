From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Wed, 10 Oct 2018 19:58:28 +0000
Message-ID: <48173.c428709678@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-428709678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=b8009621-d2b7-4150-a3a0-c6241556f7b7)

Attempted: valgrind

Partial log (click to expand)
```
/nix/store/spc8fmmpnfakxw3cm85dlwxcqmqbwvii-valgrind-3.14.0/bin/callgrind_control: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl -w"
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4757l1w73plxwzsiavravz663p89krj2-valgrind-3.14.0-dev/lib
patching script interpreter paths in /nix/store/4757l1w73plxwzsiavravz663p89krj2-valgrind-3.14.0-dev
gzipping man pages under /nix/store/5dfbwjnafgmj4x4qnwj9arlbjspbzbmm-valgrind-3.14.0-man/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5dfbwjnafgmj4x4qnwj9arlbjspbzbmm-valgrind-3.14.0-man
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6q20yiz9fhsqqrhrgwcrm0zh7b5y2f0k-valgrind-3.14.0-doc
/nix/store/spc8fmmpnfakxw3cm85dlwxcqmqbwvii-valgrind-3.14.0
```
