From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.14 -> 1.1.15
Date: Mon, 26 Mar 2018 01:03:23 +0000
Message-ID: <37822.c376019122@nixpkgs.nixlore.dev>
In-Reply-To: <37822@nixpkgs.nixlore.dev>
References: <37822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37822#issuecomment-376019122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37822&attempt_id=1805903c-91fa-4caa-a4ed-e3f008c00ab3)

Attempted: libmtp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kq4pjdw680lzs0a11hyw8xir59d7az8c-libmtp-1.1.15-dev/lib
patching script interpreter paths in /nix/store/kq4pjdw680lzs0a11hyw8xir59d7az8c-libmtp-1.1.15-dev
checking for references to /build in /nix/store/kq4pjdw680lzs0a11hyw8xir59d7az8c-libmtp-1.1.15-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qfzjg3m72z5sajq228jnq59mbrxl94s1-libmtp-1.1.15
shrinking /nix/store/qfzjg3m72z5sajq228jnq59mbrxl94s1-libmtp-1.1.15/lib/libmtp.so.9.4.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfzjg3m72z5sajq228jnq59mbrxl94s1-libmtp-1.1.15/lib
patching script interpreter paths in /nix/store/qfzjg3m72z5sajq228jnq59mbrxl94s1-libmtp-1.1.15
checking for references to /build in /nix/store/qfzjg3m72z5sajq228jnq59mbrxl94s1-libmtp-1.1.15...
/nix/store/l43arqcf2m9269ccgw98yv4gw2khik5x-libmtp-1.1.15-bin
```
