From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdynd: fix build w/gcc7
Date: Tue, 13 Mar 2018 22:05:13 +0000
Message-ID: <36935.c372834688@nixpkgs.nixlore.dev>
In-Reply-To: <36935@nixpkgs.nixlore.dev>
References: <36935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36935#issuecomment-372834688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36935&attempt_id=e144e329-a53d-484b-8567-32a5dba52d48)

Attempted: libdynd

Partial log (click to expand)
```
shrinking /nix/store/4v9qsd9sck98bdlcsh040j6by053q5ch-libdynd-0.7.2/lib/libdynd.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4v9qsd9sck98bdlcsh040j6by053q5ch-libdynd-0.7.2/lib  /nix/store/4v9qsd9sck98bdlcsh040j6by053q5ch-libdynd-0.7.2/bin
patching script interpreter paths in /nix/store/4v9qsd9sck98bdlcsh040j6by053q5ch-libdynd-0.7.2
/nix/store/4v9qsd9sck98bdlcsh040j6by053q5ch-libdynd-0.7.2/bin/libdynd-config: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4v9qsd9sck98bdlcsh040j6by053q5ch-libdynd-0.7.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/p3j7b0n0nwbrnjjrrqr607ah36idzqqg-libdynd-0.7.2-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/p3j7b0n0nwbrnjjrrqr607ah36idzqqg-libdynd-0.7.2-dev
checking for references to /build in /nix/store/p3j7b0n0nwbrnjjrrqr607ah36idzqqg-libdynd-0.7.2-dev...
```
