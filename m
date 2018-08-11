From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhapdf: fix "lhapdf list" interactive tool
Date: Sat, 11 Aug 2018 15:36:14 +0000
Message-ID: <44905.c412282732@nixpkgs.nixlore.dev>
In-Reply-To: <44905@nixpkgs.nixlore.dev>
References: <44905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44905#issuecomment-412282732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44905&attempt_id=883b4db1-731a-4499-aacb-6e9ec64361ec)

Attempted: lhapdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1
shrinking /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1/lib/python2.7/site-packages/lhapdf.so
shrinking /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1/lib/libLHAPDF.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1/lib  /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1/bin
patching script interpreter paths in /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1
/nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1/bin/.lhapdf-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1/bin/lhapdf-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1...
/nix/store/hybb14jr1cwp85w2nbj6ykbfzgbhhmi4-lhapdf-6.2.1
```
