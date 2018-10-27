From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmatrixclient: 0.3.0.2 -> 0.4.0
Date: Sat, 27 Oct 2018 16:49:23 +0000
Message-ID: <49281.c433636533@nixpkgs.nixlore.dev>
In-Reply-To: <49281@nixpkgs.nixlore.dev>
References: <49281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49281#issuecomment-433636533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49281&attempt_id=edc0ff4a-f9f5-431c-b618-7d243200e755)

Attempted: libqmatrixclient

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0
shrinking /nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0/bin/qmc-example
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0/lib  /nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0/bin
/nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0
patching script interpreter paths in /nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0
checking for references to /build in /nix/store/157iajsk2xqrcids9mm50ps0gmahpi3v-libqmatrixclient-0.4.0...
postPatchMkspecs
```
