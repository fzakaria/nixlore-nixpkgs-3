From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.11.2 -> 1.11.3
Date: Mon, 07 May 2018 11:05:53 +0000
Message-ID: <40106.c387032049@nixpkgs.nixlore.dev>
In-Reply-To: <40106@nixpkgs.nixlore.dev>
References: <40106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40106#issuecomment-387032049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40106&attempt_id=82c997c3-11d0-4be2-8961-c3bbac31caa6)

Attempted: fswatch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3
shrinking /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3/bin/fswatch
shrinking /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3/lib/libfswatch.so.9.1.0
gzipping man pages under /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3/lib  /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3/bin
patching script interpreter paths in /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3
checking for references to /build in /nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3...
/nix/store/r8axpvhxsc1wrvqlzfwyyziq45zwv7wd-fswatch-1.11.3
```
