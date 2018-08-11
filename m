From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.2 -> 2.2.3
Date: Sat, 11 Aug 2018 02:33:34 +0000
Message-ID: <44669.c412245303@nixpkgs.nixlore.dev>
In-Reply-To: <44669@nixpkgs.nixlore.dev>
References: <44669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44669#issuecomment-412245303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44669&attempt_id=c38d90a3-3bb7-4fd4-80f6-1b7723ed9a1d)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3/lib/python3.6/site-packages/urh/cythonext/path_creator.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3/lib  /nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3/bin
patching script interpreter paths in /nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3
checking for references to /build in /nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3...
wrapping `/nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3/bin/urh'...
wrapping `/nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3/bin/urh_cli'...
postPatchMkspecs
/nix/store/shfzjvjip0b25d1bpfy6bivrlmdmbxd0-urh-2.2.3
```
