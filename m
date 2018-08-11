From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhapdf: fix "lhapdf list" interactive tool
Date: Sat, 11 Aug 2018 15:35:14 +0000
Message-ID: <44905.c412282676@nixpkgs.nixlore.dev>
In-Reply-To: <44905@nixpkgs.nixlore.dev>
References: <44905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44905#issuecomment-412282676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44905&attempt_id=4fa34b63-34c1-4adb-97fd-240521236abb)

Attempted: lhapdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1
shrinking /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1/lib/python2.7/site-packages/lhapdf.so
shrinking /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1/lib/libLHAPDF.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1/lib  /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1/bin
patching script interpreter paths in /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1
/nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1/bin/.lhapdf-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1/bin/lhapdf-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1...
/nix/store/5hrdkw4acwfvdp3cphxg9h1nyh6cqrk3-lhapdf-6.2.1
```
