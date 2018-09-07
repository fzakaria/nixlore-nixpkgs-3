From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_2: 2.0.20180203 -> 2.1
Date: Fri, 07 Sep 2018 00:56:44 +0000
Message-ID: <46250.c419286955@nixpkgs.nixlore.dev>
In-Reply-To: <46250@nixpkgs.nixlore.dev>
References: <46250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46250#issuecomment-419286955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46250&attempt_id=428ea259-7f68-41d8-a0f2-526a75ca81f9)

Attempted: miniupnpc_2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1
shrinking /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1/bin/upnpc
shrinking /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1/lib/libminiupnpc.so.17
gzipping man pages under /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1/lib  /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1/bin
patching script interpreter paths in /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1
/nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1/bin/external-ip: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1...
/nix/store/amc9sffgjgbgjz4pyq95x8f0jfz3211j-miniupnpc-2.1
```
