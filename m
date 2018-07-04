From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.1.80 -> 0.2.0
Date: Wed, 04 Jul 2018 21:49:11 +0000
Message-ID: <43036.c402563699@nixpkgs.nixlore.dev>
In-Reply-To: <43036@nixpkgs.nixlore.dev>
References: <43036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43036#issuecomment-402563699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43036&attempt_id=dfd17880-22c6-4f6e-bf39-b3aed3391cae)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0/lib/libelisaLib.so.0.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0/lib  /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0/bin
patching script interpreter paths in /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0
checking for references to /build in /nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/x30qw7r713k1bpsd4zsyp11mgprb4vl5-elisa-0.2.0
```
