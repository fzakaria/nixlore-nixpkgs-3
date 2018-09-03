From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix xfce4-13.xfce4-mixer build https://hydra.nixos.org/build/80708915.
Date: Mon, 03 Sep 2018 18:19:12 +0000
Message-ID: <45971.c418172727@nixpkgs.nixlore.dev>
In-Reply-To: <45971@nixpkgs.nixlore.dev>
References: <45971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45971#issuecomment-418172727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45971&attempt_id=ff45f233-aeac-496f-bd49-28ebb83c40e2)

Attempted: xfce4-13.xfce4-mixer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0
shrinking /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0/lib/xfce4/panel/plugins/libmixer.so
shrinking /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0/bin/xfce4-mixer
gzipping man pages under /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0/lib  /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0/bin
patching script interpreter paths in /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0
checking for references to /build in /nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/vnn48vyg1v0myrwnnnrn857vj7hbypkk-xfce4-mixer-4.11.0
```
