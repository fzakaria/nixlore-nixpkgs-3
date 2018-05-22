From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.tlc: 20171206 -> 20180316
Date: Tue, 22 May 2018 18:07:14 +0000
Message-ID: <40927.c391087016@nixpkgs.nixlore.dev>
In-Reply-To: <40927@nixpkgs.nixlore.dev>
References: <40927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40927#issuecomment-391087016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40927&attempt_id=7483d681-6dcd-4948-9c68-3cd941d39fda)

Attempted: coqPackages.tlc

Partial log (click to expand)
```
mkdir -p /nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
install -m 644 *.v *.vo *.glob Makefile Makefile.coq /nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
make[1]: Leaving directory '/build/tlc-20180316/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316/lib
patching script interpreter paths in /nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316
checking for references to /build in /nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316...
/nix/store/5ga20va2kn01n534lbrxzl65w0aarbff-coq8.7-tlc-20180316
```
