From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.8 -> 1.9
Date: Thu, 15 Mar 2018 17:16:15 +0000
Message-ID: <37125.c373454652@nixpkgs.nixlore.dev>
In-Reply-To: <37125@nixpkgs.nixlore.dev>
References: <37125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37125#issuecomment-373454652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37125&attempt_id=5132af18-eabe-491a-912f-2548fda5aec3)

Attempted: time

Partial log (click to expand)
```
 /nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -c -m 644 ./doc/time.info '/nix/store/ws6fxx5avaqapx4dbj4zrgwkcr60kga4-time-1.9/share/info'
make[2]: Leaving directory '/build/time-1.9'
make[1]: Leaving directory '/build/time-1.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ws6fxx5avaqapx4dbj4zrgwkcr60kga4-time-1.9
shrinking /nix/store/ws6fxx5avaqapx4dbj4zrgwkcr60kga4-time-1.9/bin/time
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws6fxx5avaqapx4dbj4zrgwkcr60kga4-time-1.9/bin
patching script interpreter paths in /nix/store/ws6fxx5avaqapx4dbj4zrgwkcr60kga4-time-1.9
checking for references to /build in /nix/store/ws6fxx5avaqapx4dbj4zrgwkcr60kga4-time-1.9...
```
