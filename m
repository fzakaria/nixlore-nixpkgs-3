From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: fix cross compilation
Date: Tue, 27 Nov 2018 16:21:50 +0000
Message-ID: <51118.c442120936@nixpkgs.nixlore.dev>
In-Reply-To: <51118@nixpkgs.nixlore.dev>
References: <51118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51118#issuecomment-442120936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51118&attempt_id=8eb7b6ee-0a4f-4f5d-95d7-5ce0e15b051d)

Attempted: mkpasswd

Partial log (click to expand)
```
install -m 0644 mkpasswd.1 /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0
shrinking /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0/bin/mkpasswd
gzipping man pages under /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0/bin
patching script interpreter paths in /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0
checking for references to /build in /nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0...
/nix/store/1pm17lap0avy8fysv1sf6lpn1c4d4fwl-mkpasswd-5.4.0
```
