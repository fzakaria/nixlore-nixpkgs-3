From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fac: 1.0.4 -> 1.1.0
Date: Wed, 16 May 2018 15:46:26 +0000
Message-ID: <40597.c389567819@nixpkgs.nixlore.dev>
In-Reply-To: <40597@nixpkgs.nixlore.dev>
References: <40597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40597#issuecomment-389567819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40597&attempt_id=9465a6cb-311a-4a2b-8338-8d456f4acf0b)

Attempted: fac

Partial log (click to expand)
```
checking for references to /build in /nix/store/56x188wib0w7px8002l52rhfnsdp5jml-fac-1.1.0-bin...
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/qxn1zdq1x78qxgbmpzv3f50m62bgz6n6-fac-1.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qxn1zdq1x78qxgbmpzv3f50m62bgz6n6-fac-1.1.0
/nix/store/qxn1zdq1x78qxgbmpzv3f50m62bgz6n6-fac-1.1.0/share/go/src/github.com/mkchoi212/fac/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh -e"
/nix/store/qxn1zdq1x78qxgbmpzv3f50m62bgz6n6-fac-1.1.0/share/go/src/github.com/mkchoi212/fac/fac-642a3ad/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh -e"
checking for references to /build in /nix/store/qxn1zdq1x78qxgbmpzv3f50m62bgz6n6-fac-1.1.0...
/nix/store/56x188wib0w7px8002l52rhfnsdp5jml-fac-1.1.0-bin
```
