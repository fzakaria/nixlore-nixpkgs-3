From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: init at 2018-02-09
Date: Wed, 14 Mar 2018 19:58:55 +0000
Message-ID: <37016.c373155009@nixpkgs.nixlore.dev>
In-Reply-To: <37016@nixpkgs.nixlore.dev>
References: <37016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37016#issuecomment-373155009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37016&attempt_id=fa482cc6-e1e2-4c77-9460-4918f0e4d337)

Attempted: gllvm

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/cvblscllkx2whgs9cbkj2djwjgpb62dz-gllvm-2018-02-09
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cvblscllkx2whgs9cbkj2djwjgpb62dz-gllvm-2018-02-09
/nix/store/cvblscllkx2whgs9cbkj2djwjgpb62dz-gllvm-2018-02-09/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -x"
checking for references to /tmp/nix-build-gllvm-2018-02-09.drv-0 in /nix/store/cvblscllkx2whgs9cbkj2djwjgpb62dz-gllvm-2018-02-09...
/nix/store/mqzrs2zw5zls5jwp6zw0qi3d3gbhisik-gllvm-2018-02-09-bin
```
