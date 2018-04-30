From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psstop: init at 1.3
Date: Mon, 30 Apr 2018 18:30:11 +0000
Message-ID: <39737.c385487457@nixpkgs.nixlore.dev>
In-Reply-To: <39737@nixpkgs.nixlore.dev>
References: <39737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39737#issuecomment-385487457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39737&attempt_id=605543e9-efe5-426f-83e9-d5a8458c91a4)

Attempted: psstop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3
shrinking /nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3/bin/psstop
gzipping man pages under /nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3/bin
patching script interpreter paths in /nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3
checking for references to /build in /nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3...
/nix/store/d5npca77g49w1lw9whfk8m8hlpl5jc4m-psstop-1.3
```
