From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch for CVE-2018-10360
Date: Fri, 20 Jul 2018 17:02:38 +0000
Message-ID: <43856.c406663346@nixpkgs.nixlore.dev>
In-Reply-To: <43856@nixpkgs.nixlore.dev>
References: <43856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43856#issuecomment-406663346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43856&attempt_id=c032311b-1058-4696-b25b-171fbe135f44)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33
shrinking /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33/bin/file
shrinking /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33/lib  /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33/bin
patching script interpreter paths in /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33
checking for references to /build in /nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33...
/nix/store/ms2zxhz3wl4l78wi7vlkgb6pyfcl3hq6-file-5.33
```
