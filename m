From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.2 -> 0.11.3
Date: Wed, 02 May 2018 16:26:11 +0000
Message-ID: <39864.c386037764@nixpkgs.nixlore.dev>
In-Reply-To: <39864@nixpkgs.nixlore.dev>
References: <39864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39864#issuecomment-386037764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39864&attempt_id=8e8c6fd8-8ea3-4272-97a3-e2f0a1f1ba25)

Attempted: umockdev

Partial log (click to expand)
```
shrinking /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/bin/umockdev-record
shrinking /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/bin/umockdev-run
shrinking /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/lib/libumockdev-preload.so.0.0.0
shrinking /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/lib/libumockdev.so.0.3.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/lib  /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/bin
patching script interpreter paths in /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3
/nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3/bin/umockdev-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3...
/nix/store/lzgyyshqfl8ma25ixvldaz40pscq30h4-umockdev-0.11.3
```
