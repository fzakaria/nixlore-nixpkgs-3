From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.eom: 1.21.0 -> 1.21.2
Date: Fri, 24 Aug 2018 17:57:37 +0000
Message-ID: <45597.c415835334@nixpkgs.nixlore.dev>
In-Reply-To: <45597@nixpkgs.nixlore.dev>
References: <45597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45597#issuecomment-415835334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45597&attempt_id=d89a603c-1d7f-4117-a009-7aca803e6b5e)

Attempted: mate.eom

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2
shrinking /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/bin/.eom-wrapped
shrinking /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/lib/eom/plugins/libreload.so
shrinking /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/lib/eom/plugins/libfullscreen.so
shrinking /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/lib/eom/plugins/libstatusbar-date.so
gzipping man pages under /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/lib  /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2/bin
patching script interpreter paths in /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2
checking for references to /build in /nix/store/7jyr3gnl093ya785bm17lb245lf4mpk2-eom-1.21.2...
```
