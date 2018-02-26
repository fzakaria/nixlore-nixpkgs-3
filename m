From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: 2.4.2 -> 2.4.4
Date: Mon, 26 Feb 2018 09:36:19 +0000
Message-ID: <35638.c368441852@nixpkgs.nixlore.dev>
In-Reply-To: <35638@nixpkgs.nixlore.dev>
References: <35638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35638#issuecomment-368441852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35638&attempt_id=f22756e6-fc17-45e1-a047-004a67b15429)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4
shrinking /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4/bin/exempi
shrinking /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4/lib/libexempi.so.3.4.4
gzipping man pages under /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4/share/man/
/nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4/lib  /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4/bin 
patching script interpreter paths in /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4
checking for references to /tmp/nix-build-exempi-2.4.4.drv-0 in /nix/store/9039bglagidwg2w8qskvi9l6mbmvwdvh-exempi-2.4.4...
```
