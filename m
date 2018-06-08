From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Fri, 08 Jun 2018 05:04:25 +0000
Message-ID: <41655.c395648020@nixpkgs.nixlore.dev>
In-Reply-To: <41655@nixpkgs.nixlore.dev>
References: <41655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41655#issuecomment-395648020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41655&attempt_id=4fa49183-4fb6-4080-a0ae-5ba411b47e9d)

Attempted: xmlsec

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y5z1vxy9v75bpsjl4z3xg1l4m0d8iqg1-xmlsec-1.2.26/lib  /nix/store/y5z1vxy9v75bpsjl4z3xg1l4m0d8iqg1-xmlsec-1.2.26/bin
patching script interpreter paths in /nix/store/y5z1vxy9v75bpsjl4z3xg1l4m0d8iqg1-xmlsec-1.2.26
checking for references to /build in /nix/store/y5z1vxy9v75bpsjl4z3xg1l4m0d8iqg1-xmlsec-1.2.26...
shrinking RPATHs of ELF executables and libraries in /nix/store/pqmgk8hyiysrdr02di6xn0kdd661dram-xmlsec-1.2.26-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pqmgk8hyiysrdr02di6xn0kdd661dram-xmlsec-1.2.26-dev/lib  /nix/store/pqmgk8hyiysrdr02di6xn0kdd661dram-xmlsec-1.2.26-dev/bin
patching script interpreter paths in /nix/store/pqmgk8hyiysrdr02di6xn0kdd661dram-xmlsec-1.2.26-dev
/nix/store/pqmgk8hyiysrdr02di6xn0kdd661dram-xmlsec-1.2.26-dev/bin/xmlsec1-config: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/pqmgk8hyiysrdr02di6xn0kdd661dram-xmlsec-1.2.26-dev...
/nix/store/y5z1vxy9v75bpsjl4z3xg1l4m0d8iqg1-xmlsec-1.2.26
```
