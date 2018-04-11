From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Wed, 11 Apr 2018 00:18:38 +0000
Message-ID: <38711.c380287140@nixpkgs.nixlore.dev>
In-Reply-To: <38711@nixpkgs.nixlore.dev>
References: <38711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38711#issuecomment-380287140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38711&attempt_id=c1f0d124-289b-465e-81e8-42707d38733c)

Attempted: libqrencode

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0
shrinking /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0/bin/qrencode
shrinking /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0/lib/libqrencode.so.4.0.0
gzipping man pages under /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0/lib  /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0/bin
patching script interpreter paths in /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0
checking for references to /build in /nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0...
/nix/store/jvr2ixph41gfrgsd5bp1z67ff363w5c7-libqrencode-4.0.0
```
