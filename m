From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cherry-pick pgmanage-10.3.0 on release-18.03
Date: Sun, 24 Jun 2018 20:30:23 +0000
Message-ID: <42427.c399785371@nixpkgs.nixlore.dev>
In-Reply-To: <42427@nixpkgs.nixlore.dev>
References: <42427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42427#issuecomment-399785371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42427&attempt_id=86fb3ef3-63a7-43f8-9997-f929850252e3)

Attempted: pgmanage

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0
shrinking /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0/sbin/pgmanage
gzipping man pages under /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0/sbin
patching script interpreter paths in /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0
checking for references to /build in /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0...
moving /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0/sbin/* to /nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0/bin
/nix/store/97wx28czq03flvbh2949nkg2hhvmz0qx-pgmanage-10.3.0
```
