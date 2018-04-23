From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mercurial: 4.5.2 -> 4.5.3
Date: Mon, 23 Apr 2018 04:19:57 +0000
Message-ID: <39081.c383450014@nixpkgs.nixlore.dev>
In-Reply-To: <39081@nixpkgs.nixlore.dev>
References: <39081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39081#issuecomment-383450014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39081&attempt_id=9ff22e68-6b3c-492a-9758-b2fa75b0faa8)

Attempted: mercurial, tortoisehg

Partial log (click to expand)
```
shrinking /nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12/lib/python2.7/site-packages/PyQt4/QtCore.so
shrinking /nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12/lib/python2.7/site-packages/dbus/mainloop/qt.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12/lib  /nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12/bin
patching script interpreter paths in /nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12
/nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12/bin/.pyuic4-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rwsx86fwlbibcfvpb4vz1fjgv3y0d502-python2.7-PyQt-x11-gpl-4.12...
cannot build derivation '/nix/store/0vfsm1j1jzrbv93j2i0zmmsyafbx71gm-python2.7-qscintilla-2.10.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7rvnd6iasw10zyiglvahyfs561i1mix8-tortoisehg-4.5.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7rvnd6iasw10zyiglvahyfs561i1mix8-tortoisehg-4.5.3.drv' failed
```
