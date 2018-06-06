From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: 3.71 -> 3.73
Date: Wed, 06 Jun 2018 05:28:13 +0000
Message-ID: <41528.c394944548@nixpkgs.nixlore.dev>
In-Reply-To: <41528@nixpkgs.nixlore.dev>
References: <41528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41528#issuecomment-394944548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41528&attempt_id=90a5f846-b5a3-4d22-b3b8-a4077f80a72a)

Attempted: pstoedit

Partial log (click to expand)
```
gzipping man pages under /nix/store/m0nhahi727p7jwnxysk68svbyxv17k8m-pstoedit-3.73/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0nhahi727p7jwnxysk68svbyxv17k8m-pstoedit-3.73/lib  /nix/store/m0nhahi727p7jwnxysk68svbyxv17k8m-pstoedit-3.73/bin
patching script interpreter paths in /nix/store/m0nhahi727p7jwnxysk68svbyxv17k8m-pstoedit-3.73
checking for references to /build in /nix/store/m0nhahi727p7jwnxysk68svbyxv17k8m-pstoedit-3.73...
shrinking RPATHs of ELF executables and libraries in /nix/store/52xk8nd3yyx6lll09q0yv37b7xk9n5wg-pstoedit-3.73-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/52xk8nd3yyx6lll09q0yv37b7xk9n5wg-pstoedit-3.73-dev/lib
patching script interpreter paths in /nix/store/52xk8nd3yyx6lll09q0yv37b7xk9n5wg-pstoedit-3.73-dev
checking for references to /build in /nix/store/52xk8nd3yyx6lll09q0yv37b7xk9n5wg-pstoedit-3.73-dev...
```
