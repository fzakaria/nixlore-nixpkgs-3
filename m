From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: 26 -> 27
Date: Sun, 20 May 2018 23:17:53 +0000
Message-ID: <40843.c390520464@nixpkgs.nixlore.dev>
In-Reply-To: <40843@nixpkgs.nixlore.dev>
References: <40843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40843#issuecomment-390520464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40843&attempt_id=0c8a82d6-83fe-4bd4-9442-14c6a93312ef)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/lib/ngspice/xtradev.cm
shrinking /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/lib/ngspice/analog.cm
shrinking /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/lib/ngspice/digital.cm
shrinking /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/lib/ngspice/spice2poly.cm
shrinking /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/bin/cmpp
gzipping man pages under /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/lib  /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27/bin
patching script interpreter paths in /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27
checking for references to /build in /nix/store/qxv50wkxkqdfzbh89k2m1rrkznqb8d8i-libngspice-27...
```
