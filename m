From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 14:02:03 +0000
Message-ID: <38738.c381145082@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-381145082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38738&attempt_id=b63f7a4b-b660-4843-a6e6-bdeb9bc455e8)

Attempted: i3pystatus

Partial log (click to expand)
```
Successfully installed i3pystatus-3.35
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11/lib  /nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11/bin 
patching script interpreter paths in /nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11
checking for references to /build in /nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11...
wrapping `/nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11/bin/i3pystatus'...
wrapping `/nix/store/rmvqggmindlfyv77196pfvg44mgz1i5i-i3pystatus-unstable-2018-04-11/bin/i3pystatus-setting-util'...
```
