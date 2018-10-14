From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.1.3 -> 2.1.4
Date: Sun, 14 Oct 2018 10:10:31 +0000
Message-ID: <48380.c429612309@nixpkgs.nixlore.dev>
In-Reply-To: <48380@nixpkgs.nixlore.dev>
References: <48380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48380#issuecomment-429612309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48380&attempt_id=e243015b-10ed-4971-a50c-ff1b1e2a1cd9)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.1.4'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4
shrinking /nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4/lib/pgroonga.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4/lib  /nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4/bin
patching script interpreter paths in /nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4
checking for references to /build in /nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4...
/nix/store/01a28wcxcz8ycvdp58hz3nm1hjhhny9v-pgroonga-2.1.4
```
