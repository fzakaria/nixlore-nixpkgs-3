From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.9.20 -> 1.10.4
Date: Fri, 07 Sep 2018 06:58:57 +0000
Message-ID: <46293.c419342620@nixpkgs.nixlore.dev>
In-Reply-To: <46293@nixpkgs.nixlore.dev>
References: <46293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46293#issuecomment-419342620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46293&attempt_id=4b7899e9-50a0-4f82-bc8c-dea6ae7c37c3)

Attempted: duo-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4
shrinking /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/sbin/login_duo
shrinking /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/lib/security/pam_duo.so
gzipping man pages under /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/lib  /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/sbin
patching script interpreter paths in /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4
checking for references to /build in /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4...
moving /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/sbin/* to /nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4/bin
/nix/store/f973vb8cmcbilflp2mi9hahjwbax9hzg-duo-unix-1.10.4
```
