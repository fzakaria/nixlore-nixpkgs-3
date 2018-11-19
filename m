From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.10.5 -> 1.11.0
Date: Mon, 19 Nov 2018 22:09:08 +0000
Message-ID: <50793.c440059583@nixpkgs.nixlore.dev>
In-Reply-To: <50793@nixpkgs.nixlore.dev>
References: <50793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50793#issuecomment-440059583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50793&attempt_id=f4ee3d70-6c84-4f30-9145-5df1fd4c5a88)

Attempted: duo-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0
shrinking /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/sbin/login_duo
shrinking /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/lib/security/pam_duo.so
gzipping man pages under /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/lib  /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/sbin
patching script interpreter paths in /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0
checking for references to /build in /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0...
moving /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/sbin/* to /nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0/bin
/nix/store/9cy7blnwf8p6d94x5smx2m8smdygmzqd-duo-unix-1.11.0
```
