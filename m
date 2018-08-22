From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.23 -> 1.8.24
Date: Wed, 22 Aug 2018 21:30:54 +0000
Message-ID: <45476.c415187480@nixpkgs.nixlore.dev>
In-Reply-To: <45476@nixpkgs.nixlore.dev>
References: <45476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45476#issuecomment-415187480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45476&attempt_id=2a6c541a-fb5f-498b-b5dc-cd16a5e51c92)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/libexec/sudo/sudoers.so
shrinking /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/libexec/sudo/group_file.so
shrinking /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/libexec/sudo/libsudo_util.so.0.0.0
gzipping man pages under /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/libexec  /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/bin  /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/sbin
patching script interpreter paths in /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24
checking for references to /build in /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24...
moving /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/sbin/* to /nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24/bin
/nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24
```
