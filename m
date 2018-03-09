From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.2.9 -> 1.2.10
Date: Fri, 09 Mar 2018 07:08:43 +0000
Message-ID: <36610.c371731820@nixpkgs.nixlore.dev>
In-Reply-To: <36610@nixpkgs.nixlore.dev>
References: <36610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36610#issuecomment-371731820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36610&attempt_id=c13c5588-82ef-4c52-bdf7-cd75c3db07d8)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10
shrinking /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10/bin/rime_deployer
shrinking /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10/bin/rime_dict_manager
shrinking /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10/lib/librime.so.1.2.10
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10/lib  /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10/bin
patching script interpreter paths in /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10
checking for references to /build in /nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10...
/nix/store/7fjp5mc5jzq417kyz91vv7b0j7p0fzkp-librime-1.2.10
```
