From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 06:04:23 +0000
Message-ID: <35800.c368757883@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368757883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35800&attempt_id=29ac810b-3869-447d-99e8-c33d83e6e25f)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0
shrinking /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode
shrinking /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/lib/libqrencode.so.4.0.0
gzipping man pages under /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/lib  /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin 
patching script interpreter paths in /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0
checking for references to /tmp/nix-build-libqrencode-4.0.0.drv-0 in /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0...
/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0
```
