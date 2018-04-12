From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.6.5 -> 2.6.6
Date: Thu, 12 Apr 2018 14:19:12 +0000
Message-ID: <38846.c380821890@nixpkgs.nixlore.dev>
In-Reply-To: <38846@nixpkgs.nixlore.dev>
References: <38846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38846#issuecomment-380821890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38846&attempt_id=cdaf706d-ea8c-44a0-92e9-1a9350f32d65)

Attempted: knot-dns

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hpbwm29rwhm5ixcf7jzgvcxyz8xk9bj-knot-dns-2.6.6/lib
patching script interpreter paths in /nix/store/4hpbwm29rwhm5ixcf7jzgvcxyz8xk9bj-knot-dns-2.6.6
checking for references to /build in /nix/store/4hpbwm29rwhm5ixcf7jzgvcxyz8xk9bj-knot-dns-2.6.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/h834wvni9lfafr28wizp67h35z6dfz6h-knot-dns-2.6.6-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h834wvni9lfafr28wizp67h35z6dfz6h-knot-dns-2.6.6-dev/lib
patching script interpreter paths in /nix/store/h834wvni9lfafr28wizp67h35z6dfz6h-knot-dns-2.6.6-dev
checking for references to /build in /nix/store/h834wvni9lfafr28wizp67h35z6dfz6h-knot-dns-2.6.6-dev...
/nix/store/xlxad7rzpbh9bk2bjs51n66nk7drlr5h-knot-dns-2.6.6-bin
```
