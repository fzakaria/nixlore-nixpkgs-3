From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.1 -> 1.2
Date: Sat, 03 Mar 2018 15:34:36 +0000
Message-ID: <36251.c370156182@nixpkgs.nixlore.dev>
In-Reply-To: <36251@nixpkgs.nixlore.dev>
References: <36251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36251#issuecomment-370156182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36251&attempt_id=422167c6-93a3-4f7d-80bf-8575ba94b896)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9fgv6jvdfg60fx8ddfv7qqvbqcgrh4hh-radare2-cutter-1.2
shrinking /nix/store/9fgv6jvdfg60fx8ddfv7qqvbqcgrh4hh-radare2-cutter-1.2/bin/cutter
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fgv6jvdfg60fx8ddfv7qqvbqcgrh4hh-radare2-cutter-1.2/bin 
patching script interpreter paths in /nix/store/9fgv6jvdfg60fx8ddfv7qqvbqcgrh4hh-radare2-cutter-1.2
checking for references to /tmp/nix-build-radare2-cutter-1.2.drv-0 in /nix/store/9fgv6jvdfg60fx8ddfv7qqvbqcgrh4hh-radare2-cutter-1.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/9fgv6jvdfg60fx8ddfv7qqvbqcgrh4hh-radare2-cutter-1.2
```
