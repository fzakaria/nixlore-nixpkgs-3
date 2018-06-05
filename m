From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.7.3 -> 11.7.4
Date: Tue, 05 Jun 2018 22:52:38 +0000
Message-ID: <41510.c394885582@nixpkgs.nixlore.dev>
In-Reply-To: <41510@nixpkgs.nixlore.dev>
References: <41510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41510#issuecomment-394885582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41510&attempt_id=e8dd9ea7-8324-4533-b218-e53a0f29630b)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/bin/sar
shrinking /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/lib/sa/sadc
gzipping man pages under /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/lib  /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/bin
patching script interpreter paths in /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4
/nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4...
/nix/store/3d5nxdj6lhscslhprxai4advgbqhqsza-sysstat-11.7.4
```
