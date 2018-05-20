From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: use toPythonApplication
Date: Sun, 20 May 2018 19:06:49 +0000
Message-ID: <40831.c390503942@nixpkgs.nixlore.dev>
In-Reply-To: <40831@nixpkgs.nixlore.dev>
References: <40831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40831#issuecomment-390503942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40831&attempt_id=e9a66723-ec18-45d8-b7f3-66d9b61674b1)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.5.9
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09
gzipping man pages under /nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09/lib  /nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09/bin
patching script interpreter paths in /nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09
checking for references to /build in /nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09...
wrapping `/nix/store/hbws7g2ffayby9siad2ksavbpabqrapf-python2.7-youtube-dl-2018.05.09/bin/youtube-dl'...
```
