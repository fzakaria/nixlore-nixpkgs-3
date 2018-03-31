From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.1 -> 3.5.2
Date: Sat, 31 Mar 2018 12:50:59 +0000
Message-ID: <38214.c377690915@nixpkgs.nixlore.dev>
In-Reply-To: <38214@nixpkgs.nixlore.dev>
References: <38214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38214#issuecomment-377690915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38214&attempt_id=dbbd9e71-7b0a-410c-9d2e-79f3f6ec6f28)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.5.2'
make[1]: Leaving directory '/build/libsass-3.5.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d35w1sv86j09vq8kginav1rrjc0vdgl1-libsass-3.5.2
shrinking /nix/store/d35w1sv86j09vq8kginav1rrjc0vdgl1-libsass-3.5.2/lib/libsass.so.1.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d35w1sv86j09vq8kginav1rrjc0vdgl1-libsass-3.5.2/lib
patching script interpreter paths in /nix/store/d35w1sv86j09vq8kginav1rrjc0vdgl1-libsass-3.5.2
checking for references to /build in /nix/store/d35w1sv86j09vq8kginav1rrjc0vdgl1-libsass-3.5.2...
/nix/store/d35w1sv86j09vq8kginav1rrjc0vdgl1-libsass-3.5.2
```
