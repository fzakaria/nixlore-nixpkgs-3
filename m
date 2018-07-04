From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.1 -> 0.42.2
Date: Wed, 04 Jul 2018 05:50:00 +0000
Message-ID: <42991.c402370480@nixpkgs.nixlore.dev>
In-Reply-To: <42991@nixpkgs.nixlore.dev>
References: <42991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42991#issuecomment-402370480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42991&attempt_id=f0bfb681-20a8-4d86-be2b-734b21a56b56)

Attempted: libivykis

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ivykis-0.42.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2
shrinking /nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2/lib/libivykis.so.0.5.4
gzipping man pages under /nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2/lib
patching script interpreter paths in /nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2
checking for references to /build in /nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2...
/nix/store/nc431gbaaq5g7qjbxqlasm6lqfzlra16-libivykis-0.42.2
```
