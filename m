From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.8.0 -> 2.8.1
Date: Fri, 05 Oct 2018 13:31:48 +0000
Message-ID: <47857.c427366979@nixpkgs.nixlore.dev>
In-Reply-To: <47857@nixpkgs.nixlore.dev>
References: <47857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47857#issuecomment-427366979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47857&attempt_id=b048ef2a-168c-4e74-8e45-988be65977b8)

Attempted: sec

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/mqzgshfr82zk5qbvcfasrkzwi3wj977x-sec-2.8.1/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqzgshfr82zk5qbvcfasrkzwi3wj977x-sec-2.8.1/bin
patching script interpreter paths in /nix/store/mqzgshfr82zk5qbvcfasrkzwi3wj977x-sec-2.8.1
/nix/store/mqzgshfr82zk5qbvcfasrkzwi3wj977x-sec-2.8.1/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl -w"
/nix/store/mqzgshfr82zk5qbvcfasrkzwi3wj977x-sec-2.8.1
```
