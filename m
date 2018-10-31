From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl updated, tested on nixos x86_64
Date: Wed, 31 Oct 2018 22:57:50 +0000
Message-ID: <49558.c434875863@nixpkgs.nixlore.dev>
In-Reply-To: <49558@nixpkgs.nixlore.dev>
References: <49558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49558#issuecomment-434875863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49558&attempt_id=3afe39d4-b879-419e-83fc-093042bcedc5)

Attempted: maxima

Partial log (click to expand)
```
gzipping man pages under /nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/lib  /nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/libexec  /nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0
/nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0...
/nix/store/f87hhr0mi5nvdvq6g70xs9sg9igkgn6r-maxima-5.41.0
```
