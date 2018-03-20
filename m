From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.2 -> 1.0.3
Date: Tue, 20 Mar 2018 20:25:34 +0000
Message-ID: <37487.c374744298@nixpkgs.nixlore.dev>
In-Reply-To: <37487@nixpkgs.nixlore.dev>
References: <37487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37487#issuecomment-374744298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37487&attempt_id=33fd0938-3df9-4609-8d82-c8f3006f8f86)

Attempted: libtirpc

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libtirpc-1.0.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3
shrinking /nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3/lib/libtirpc.so.3.0.0
gzipping man pages under /nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3/lib
patching script interpreter paths in /nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3
checking for references to /build in /nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3...
/nix/store/82v5gjx6apfbwn42yk9hwqa2las9q67g-libtirpc-1.0.3
```
