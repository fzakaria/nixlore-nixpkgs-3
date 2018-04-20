From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.11.2 -> 2.11.4
Date: Fri, 20 Apr 2018 12:45:52 +0000
Message-ID: <39239.c383084460@nixpkgs.nixlore.dev>
In-Reply-To: <39239@nixpkgs.nixlore.dev>
References: <39239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39239#issuecomment-383084460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39239&attempt_id=a7b34de2-64e0-436d-bba1-b326c354d2c7)

Attempted: gqrx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0162cnf1knmpb5r0j7qrsq85m5xh8day-gqrx-2.11.4
shrinking /nix/store/0162cnf1knmpb5r0j7qrsq85m5xh8day-gqrx-2.11.4/bin/gqrx
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0162cnf1knmpb5r0j7qrsq85m5xh8day-gqrx-2.11.4/bin
patching script interpreter paths in /nix/store/0162cnf1knmpb5r0j7qrsq85m5xh8day-gqrx-2.11.4
checking for references to /build in /nix/store/0162cnf1knmpb5r0j7qrsq85m5xh8day-gqrx-2.11.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/0162cnf1knmpb5r0j7qrsq85m5xh8day-gqrx-2.11.4
```
