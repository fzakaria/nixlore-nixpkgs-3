From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitRemoteGcrypt: 1.0.3 -> 1.1
Date: Mon, 30 Apr 2018 23:19:40 +0000
Message-ID: <39770.c385557017@nixpkgs.nixlore.dev>
In-Reply-To: <39770@nixpkgs.nixlore.dev>
References: <39770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39770#issuecomment-385557017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39770&attempt_id=26768646-6784-4a7a-aa8e-4260a67f8dcc)

Attempted: gitAndTools.gitRemoteGcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xqncvvl7rynvbw0lf27d68qj879s26bm-git-remote-gcrypt-1.1/bin
patching script interpreter paths in /nix/store/xqncvvl7rynvbw0lf27d68qj879s26bm-git-remote-gcrypt-1.1
/nix/store/xqncvvl7rynvbw0lf27d68qj879s26bm-git-remote-gcrypt-1.1/bin/.git-remote-gcrypt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xqncvvl7rynvbw0lf27d68qj879s26bm-git-remote-gcrypt-1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/m5vix8vs6a82gnm6pm8y2hh6gvqwsw2x-git-remote-gcrypt-1.1-man
gzipping man pages under /nix/store/m5vix8vs6a82gnm6pm8y2hh6gvqwsw2x-git-remote-gcrypt-1.1-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m5vix8vs6a82gnm6pm8y2hh6gvqwsw2x-git-remote-gcrypt-1.1-man
checking for references to /build in /nix/store/m5vix8vs6a82gnm6pm8y2hh6gvqwsw2x-git-remote-gcrypt-1.1-man...
/nix/store/xqncvvl7rynvbw0lf27d68qj879s26bm-git-remote-gcrypt-1.1
```
