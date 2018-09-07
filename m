From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_2: 2.0.20180203 -> 2.1
Date: Fri, 07 Sep 2018 00:56:16 +0000
Message-ID: <46250.c419286882@nixpkgs.nixlore.dev>
In-Reply-To: <46250@nixpkgs.nixlore.dev>
References: <46250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46250#issuecomment-419286882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46250&attempt_id=60ada85d-3743-4de9-b3d3-fe3b7b60b709)

Attempted: miniupnpc_2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1
shrinking /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1/lib/libminiupnpc.so.17
shrinking /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1/bin/upnpc
gzipping man pages under /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1/lib  /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1/bin
patching script interpreter paths in /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1
/nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1/bin/external-ip: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1...
/nix/store/iwyk1di76xm5sgv70lwbb1y2siz0r6nl-miniupnpc-2.1
```
