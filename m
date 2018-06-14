From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-settings-daemon: 1.20.1 -> 1.20.3
Date: Thu, 14 Jun 2018 09:50:57 +0000
Message-ID: <41985.c397238585@nixpkgs.nixlore.dev>
In-Reply-To: <41985@nixpkgs.nixlore.dev>
References: <41985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41985#issuecomment-397238585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41985&attempt_id=367addb4-f264-4474-8152-3d8a479231b3)

Attempted: mate.mate-settings-daemon

Partial log (click to expand)
```
shrinking /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/lib/mate-settings-daemon/libkeybindings.so
shrinking /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/lib/mate-settings-daemon/libsmartcard.so
shrinking /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/lib/mate-settings-daemon/libxrdb.so
shrinking /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/lib/mate-settings-daemon/libmedia-keys.so
shrinking /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/lib/mate-settings-daemon/libtyping-break.so
gzipping man pages under /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/lib  /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3/libexec
patching script interpreter paths in /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3
checking for references to /build in /nix/store/gdndnz6arz8xpvppphm7jxsyfsm7nq2y-mate-settings-daemon-1.20.3...
```
