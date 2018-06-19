From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-notification-daemon: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 12:53:47 +0000
Message-ID: <42230.c398388133@nixpkgs.nixlore.dev>
In-Reply-To: <42230@nixpkgs.nixlore.dev>
References: <42230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42230#issuecomment-398388133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42230&attempt_id=1cdb19e9-98b3-4cbf-a2aa-6e396d9e63f7)

Attempted: mate.mate-notification-daemon

Partial log (click to expand)
```
shrinking /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/lib/mate-notification-daemon/engines/libslider.so
shrinking /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/lib/mate-notification-daemon/engines/libnodoka.so
shrinking /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/lib/mate-notification-daemon/engines/libcoco.so
shrinking /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/libexec/.mate-notification-daemon-wrapped
gzipping man pages under /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/lib  /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/libexec  /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1/bin
patching script interpreter paths in /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1
checking for references to /build in /nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1...
/nix/store/3az638ymia7csqi8d2fy34pq85xni96y-mate-notification-daemon-1.20.1
```
