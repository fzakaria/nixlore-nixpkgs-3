From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qalculate-gtk: 2.6.0 -> 2.6.1
Date: Wed, 11 Jul 2018 08:05:01 +0000
Message-ID: <43327.c404081665@nixpkgs.nixlore.dev>
In-Reply-To: <43327@nixpkgs.nixlore.dev>
References: <43327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43327#issuecomment-404081665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43327&attempt_id=2efa35c3-b97a-44a8-8828-37de00dc77ea)

Attempted: qalculate-gtk

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1/bin/qalculate-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1
shrinking /nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1/bin/.qalculate-gtk-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1/bin
patching script interpreter paths in /nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1
checking for references to /build in /nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1...
/nix/store/4c3z1qv7hg36qkcs7y27p79s6j1yr15n-qalculate-gtk-2.6.1
```
