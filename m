From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-system-monitor: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 05:05:40 +0000
Message-ID: <42490.c399729729@nixpkgs.nixlore.dev>
In-Reply-To: <42490@nixpkgs.nixlore.dev>
References: <42490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42490#issuecomment-399729729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42490&attempt_id=c9225395-194a-4ab8-8423-1200544def06)

Attempted: mate.mate-system-monitor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1
shrinking /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1/libexec/mate-system-monitor/.msm-renice-wrapped
shrinking /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1/libexec/mate-system-monitor/.msm-kill-wrapped
shrinking /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1/bin/.mate-system-monitor-wrapped
gzipping man pages under /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1/libexec  /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1/bin
patching script interpreter paths in /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1
checking for references to /build in /nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1...
/nix/store/a61kr2wfvyxv0227hznhwjc5vc0g828f-mate-system-monitor-1.20.1
```
