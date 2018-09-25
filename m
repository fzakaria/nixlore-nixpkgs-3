From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: linux_testing_bcachefs, dolphinEmuMaster, easyjson, quicktemplate, hydron
Date: Tue, 25 Sep 2018 18:39:51 +0000
Message-ID: <47335.c424455425@nixpkgs.nixlore.dev>
In-Reply-To: <47335@nixpkgs.nixlore.dev>
References: <47335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47335#issuecomment-424455425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47335&attempt_id=477c9bec-b921-4c8a-919d-2daf827206e1)

Attempted: easyjson, quicktemplate, hydron

The following builds were skipped because they don't evaluate on aarch64-linux: dolphinEmuMaster

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2ffpfvhknqn5cy4wypy35qk1sgk9zqbd-hydron-unstable-2018-09-25-bin
shrinking /nix/store/2ffpfvhknqn5cy4wypy35qk1sgk9zqbd-hydron-unstable-2018-09-25-bin/bin/hydron
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ffpfvhknqn5cy4wypy35qk1sgk9zqbd-hydron-unstable-2018-09-25-bin/bin
patching script interpreter paths in /nix/store/2ffpfvhknqn5cy4wypy35qk1sgk9zqbd-hydron-unstable-2018-09-25-bin
checking for references to /build in /nix/store/2ffpfvhknqn5cy4wypy35qk1sgk9zqbd-hydron-unstable-2018-09-25-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/chh1p3xfiycg975zyqqn6rwx7qaabvjz-easyjson-unstable-2018-08-23-bin
/nix/store/d3h4wmh9ncf5yllzx481vvr7kmmgw4a0-quicktemplate-unstable-2018-09-06-bin
/nix/store/2ffpfvhknqn5cy4wypy35qk1sgk9zqbd-hydron-unstable-2018-09-25-bin
```
