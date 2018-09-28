From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.17 -> 1.2.18
Date: Fri, 28 Sep 2018 20:47:26 +0000
Message-ID: <47014.c425561247@nixpkgs.nixlore.dev>
In-Reply-To: <47014@nixpkgs.nixlore.dev>
References: <47014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47014#issuecomment-425561247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47014&attempt_id=b33ae98b-c303-4d7a-b600-d9d3776386fc)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/lib/rsyslog/lmnet.so
shrinking /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/lib/rsyslog/lmzlibw.so
shrinking /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/lib/rsyslog/lmregexp.so
gzipping man pages under /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/lib  /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/bin  /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/sbin
patching script interpreter paths in /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0
checking for references to /build in /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0...
moving /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/sbin/* to /nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0/bin
/nix/store/c0mcbklysqylbksakq87di8c3qghgkf6-rsyslog-8.37.0
```
