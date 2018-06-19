From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpfm: 4.9.0 -> 4.10.0
Date: Tue, 19 Jun 2018 17:20:15 +0000
Message-ID: <42004.c398477895@nixpkgs.nixlore.dev>
In-Reply-To: <42004@nixpkgs.nixlore.dev>
References: <42004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42004#issuecomment-398477895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42004&attempt_id=9e91d006-5bb9-436f-a32b-82c6adea8a6b)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.0/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0
shrinking /nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0/lib/libpfm.so.4.10.0
gzipping man pages under /nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0/lib
patching script interpreter paths in /nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0
checking for references to /build in /nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0...
/nix/store/564cqiqi7vac5z9p0ngn6vdrihk4fs89-libpfm-4.10.0
```
