From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitRemoteGcrypt: 1.0.3 -> 1.1
Date: Mon, 30 Apr 2018 23:19:32 +0000
Message-ID: <39770.c385556989@nixpkgs.nixlore.dev>
In-Reply-To: <39770@nixpkgs.nixlore.dev>
References: <39770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39770#issuecomment-385556989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39770&attempt_id=b6e3a963-3392-4785-9326-c0ba73e5097e)

Attempted: gitAndTools.gitRemoteGcrypt

Partial log (click to expand)
```
Moving /nix/store/92mlxn4s7bj2fmsp30v7zq7m5d1gj89z-git-remote-gcrypt-1.1/share/man to /nix/store/ardgywbis25b3kd0b4qhj4i0gww08508-git-remote-gcrypt-1.1-man/share/man
Removing empty /nix/store/92mlxn4s7bj2fmsp30v7zq7m5d1gj89z-git-remote-gcrypt-1.1/share/ and (possibly) its parents
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/92mlxn4s7bj2fmsp30v7zq7m5d1gj89z-git-remote-gcrypt-1.1/bin
patching script interpreter paths in /nix/store/92mlxn4s7bj2fmsp30v7zq7m5d1gj89z-git-remote-gcrypt-1.1
/nix/store/92mlxn4s7bj2fmsp30v7zq7m5d1gj89z-git-remote-gcrypt-1.1/bin/.git-remote-gcrypt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
gzipping man pages under /nix/store/ardgywbis25b3kd0b4qhj4i0gww08508-git-remote-gcrypt-1.1-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ardgywbis25b3kd0b4qhj4i0gww08508-git-remote-gcrypt-1.1-man
/nix/store/92mlxn4s7bj2fmsp30v7zq7m5d1gj89z-git-remote-gcrypt-1.1
```
