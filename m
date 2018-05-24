From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.2 -> 1.1.3
Date: Thu, 24 May 2018 21:54:15 +0000
Message-ID: <41056.c391877996@nixpkgs.nixlore.dev>
In-Reply-To: <41056@nixpkgs.nixlore.dev>
References: <41056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41056#issuecomment-391877996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41056&attempt_id=a753bc9c-6ae2-4b4e-a0d9-c18ea6dfdb66)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3/lib/cmake/nanomsg/nanomsg-config-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3
shrinking /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3/lib/libnanomsg.so.5.1.0
shrinking /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3/bin/nanocat
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3/lib  /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3/bin
patching script interpreter paths in /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3
checking for references to /build in /nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3...
/nix/store/99xf20lzk3kdwn4sbghk3g6qdbcx8d1b-nanomsg-1.1.3
```
