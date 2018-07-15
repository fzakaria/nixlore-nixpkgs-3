From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.05.18 -> 2018.07.10
Date: Sun, 15 Jul 2018 07:19:01 +0000
Message-ID: <43548.c405072595@nixpkgs.nixlore.dev>
In-Reply-To: <43548@nixpkgs.nixlore.dev>
References: <43548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43548#issuecomment-405072595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43548&attempt_id=4db53fde-42f3-4990-90e7-99343fa61b27)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.7.10
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10
gzipping man pages under /nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10/lib  /nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10/bin
patching script interpreter paths in /nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10
checking for references to /build in /nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10...
wrapping `/nix/store/2is783ra9vfh60y3b2h87hfs6rmpbw39-python2.7-youtube-dl-2018.07.10/bin/youtube-dl'...
```
