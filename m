From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: add nfs and smb support
Date: Fri, 03 Aug 2018 19:54:55 +0000
Message-ID: <43934.c410359671@nixpkgs.nixlore.dev>
In-Reply-To: <43934@nixpkgs.nixlore.dev>
References: <43934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43934#issuecomment-410359671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43934&attempt_id=158fad0f-3bd4-4443-954d-d4fbdff97378)

Attempted: mpd

Partial log (click to expand)
```
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 644 doc/mpd.conf.5 '/nix/store/qzz1h1if565ah4h9n1al8fvygn5j6q8f-mpd-0.20.20/share/man/man5'
make[2]: Leaving directory '/private/tmp/nix-build-mpd-0.20.20.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-mpd-0.20.20.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/qzz1h1if565ah4h9n1al8fvygn5j6q8f-mpd-0.20.20/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qzz1h1if565ah4h9n1al8fvygn5j6q8f-mpd-0.20.20/bin
patching script interpreter paths in /nix/store/qzz1h1if565ah4h9n1al8fvygn5j6q8f-mpd-0.20.20
/nix/store/qzz1h1if565ah4h9n1al8fvygn5j6q8f-mpd-0.20.20
```
