From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] procps-ng: 3.3.12 -> 3.3.15
Date: Thu, 31 May 2018 20:52:42 +0000
Message-ID: <41326.c393676102@nixpkgs.nixlore.dev>
In-Reply-To: <41326@nixpkgs.nixlore.dev>
References: <41326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41326#issuecomment-393676102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41326&attempt_id=43673a26-28fc-4e2d-9d01-04983253ccbd)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/bin/free
shrinking /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/bin/ps
shrinking /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/lib/libprocps.so.7.1.0
gzipping man pages under /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/lib  /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/bin  /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/sbin
patching script interpreter paths in /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15
checking for references to /build in /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15...
moving /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/sbin/* to /nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15/bin
/nix/store/fwzrax38xl6bspfy2vcd7fp3zz2qj65j-procps-3.3.15
```
