From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.0 -> 0.2.1
Date: Fri, 13 Jul 2018 12:12:35 +0000
Message-ID: <43478.c404815327@nixpkgs.nixlore.dev>
In-Reply-To: <43478@nixpkgs.nixlore.dev>
References: <43478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43478#issuecomment-404815327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43478&attempt_id=124ec766-33e8-4730-85b3-54b369afc6d4)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1/lib/libelisaLib.so.0.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1/lib  /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1/bin
patching script interpreter paths in /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1
checking for references to /build in /nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/h4b7vg2s0hkrl4a7cblyycba1nil00lz-elisa-0.2.1
```
