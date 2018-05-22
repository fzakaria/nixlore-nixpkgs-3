From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.tlc: 20171206 -> 20180316
Date: Tue, 22 May 2018 17:49:33 +0000
Message-ID: <40927.c391081313@nixpkgs.nixlore.dev>
In-Reply-To: <40927@nixpkgs.nixlore.dev>
References: <40927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40927#issuecomment-391081313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40927&attempt_id=19761cff-4c16-4b8a-b6d6-10a0994af412)

Attempted: coqPackages.tlc

Partial log (click to expand)
```
mkdir -p /nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
install -m 644 *.v *.vo *.glob Makefile Makefile.coq /nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
make[1]: Leaving directory '/build/tlc-20180316/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316/lib
patching script interpreter paths in /nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316
checking for references to /build in /nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316...
/nix/store/33kn7giv3w4sxrm4vcxi0bzpx0627s22-coq8.7-tlc-20180316
```
