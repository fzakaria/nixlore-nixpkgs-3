From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: 2.3.1 -> 2.4.0
Date: Mon, 30 Apr 2018 21:19:14 +0000
Message-ID: <39753.c385532172@nixpkgs.nixlore.dev>
In-Reply-To: <39753@nixpkgs.nixlore.dev>
References: <39753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39753#issuecomment-385532172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39753&attempt_id=4a8910ea-d21a-4570-971e-c34811625523)

Attempted: makeself

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0
gzipping man pages under /nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0
/nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0...
/nix/store/5j88qgnbbry87m8164s0a9agvz92z36q-makeself-2.4.0
```
