From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Wed, 15 Aug 2018 22:19:59 +0000
Message-ID: <45056.c413356962@nixpkgs.nixlore.dev>
In-Reply-To: <45056@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#issuecomment-413356962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45056&attempt_id=67ff66f4-aa2f-49cc-a3e6-75fd67f10f14)

Attempted: _20kly

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4/bin
patching script interpreter paths in /nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4
/nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4/bin/lightyears: interpreter directive changed from "/usr/bin/python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4/share/lightyears: interpreter directive changed from "/usr/bin/python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4...
wrapping `/nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4/bin/lightyears'...
/nix/store/0yr9r6h8qnspdb0nvnphy0l0gnbcs8la-20kly-1.4
```
