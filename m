From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 2018-04-28 -> 1.2.0
Date: Thu, 03 May 2018 00:53:36 +0000
Message-ID: <39900.c386164895@nixpkgs.nixlore.dev>
In-Reply-To: <39900@nixpkgs.nixlore.dev>
References: <39900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39900#issuecomment-386164895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39900&attempt_id=de79e62f-c371-454b-a480-2ed42a6813ed)

Attempted: gllvm

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/b9w8wl0zg3hmbnpk69y2mf8is0bjcz22-gllvm-1.2.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b9w8wl0zg3hmbnpk69y2mf8is0bjcz22-gllvm-1.2.0
/nix/store/b9w8wl0zg3hmbnpk69y2mf8is0bjcz22-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash -x"
/nix/store/b9w8wl0zg3hmbnpk69y2mf8is0bjcz22-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/b9w8wl0zg3hmbnpk69y2mf8is0bjcz22-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/b9w8wl0zg3hmbnpk69y2mf8is0bjcz22-gllvm-1.2.0...
/nix/store/sjk9m2c8divly50l5ni8gp068z3p3nk6-gllvm-1.2.0-bin
```
