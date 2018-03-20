From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.10 -> 2.11.1
Date: Tue, 20 Mar 2018 11:45:14 +0000
Message-ID: <37434.c374568356@nixpkgs.nixlore.dev>
In-Reply-To: <37434@nixpkgs.nixlore.dev>
References: <37434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37434#issuecomment-374568356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37434&attempt_id=4d415c47-d944-44cf-9494-dc38b13edfe2)

Attempted: gqrx

Partial log (click to expand)
```
shrinking /nix/store/ssp3s6zmkyx83kqri9wzb94f7h433ggv-python2.7-PyQt-x11-gpl-4.12/lib/python2.7/site-packages/dbus/mainloop/qt.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssp3s6zmkyx83kqri9wzb94f7h433ggv-python2.7-PyQt-x11-gpl-4.12/lib  /nix/store/ssp3s6zmkyx83kqri9wzb94f7h433ggv-python2.7-PyQt-x11-gpl-4.12/bin
patching script interpreter paths in /nix/store/ssp3s6zmkyx83kqri9wzb94f7h433ggv-python2.7-PyQt-x11-gpl-4.12
/nix/store/ssp3s6zmkyx83kqri9wzb94f7h433ggv-python2.7-PyQt-x11-gpl-4.12/bin/.pyuic4-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ssp3s6zmkyx83kqri9wzb94f7h433ggv-python2.7-PyQt-x11-gpl-4.12...
cannot build derivation '/nix/store/izfrg7qxphlhbkcka6sqsh48c94k2vyi-gnuradio-3.7.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/macz8h98vs9z9rklm5n4hwv4lls94w07-gnuradio-osmosdr-0.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wwbh0743w56x7mcimd7jh1rcv3xznibi-gqrx-2.11.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wwbh0743w56x7mcimd7jh1rcv3xznibi-gqrx-2.11.1.drv' failed
```
