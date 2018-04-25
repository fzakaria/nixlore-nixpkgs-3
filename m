From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.90 -> 4.91
Date: Wed, 25 Apr 2018 18:04:17 +0000
Message-ID: <39497.c384380156@nixpkgs.nixlore.dev>
In-Reply-To: <39497@nixpkgs.nixlore.dev>
References: <39497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39497#issuecomment-384380156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39497&attempt_id=5fe596b5-18c3-426e-8fed-19fef74be762)

Attempted: lsof

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91/man to /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91
shrinking /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91/bin/lsof
gzipping man pages under /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91/bin
patching script interpreter paths in /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91
checking for references to /build in /nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91...
/nix/store/k5kq2iw6j4nzbl04xa5ijvwxkd42s213-lsof-4.91
```
