From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Darwin support
Date: Thu, 01 Mar 2018 14:29:24 +0000
Message-ID: <36162.c369608875@nixpkgs.nixlore.dev>
In-Reply-To: <36162@nixpkgs.nixlore.dev>
References: <36162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36162#issuecomment-369608875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36162&attempt_id=573187c4-27f5-4234-9a70-8a30ff3b3ad9)

Partial log (click to expand)
```
shrinking /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4/lib/libwireshark.so.10.1.4
shrinking /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4/lib/libwsutil.so.8.0.0
shrinking /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4/lib/libwscodecs.so.1.1.0
gzipping man pages under /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4/lib  /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4/bin 
patching script interpreter paths in /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4
checking for references to /tmp/nix-build-wireshark-qt-2.4.4.drv-0 in /nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4...
postPatchMkspecs
/nix/store/gv05ax3ibk0d8banm1g5paaq76a6cppa-wireshark-qt-2.4.4
```
