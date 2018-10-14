From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP][18.09] fwupd: Fix daemon config not being found
Date: Sun, 14 Oct 2018 18:24:43 +0000
Message-ID: <48430.c429649728@nixpkgs.nixlore.dev>
In-Reply-To: <48430@nixpkgs.nixlore.dev>
References: <48430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48430#issuecomment-429649728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48430&attempt_id=daf22346-9fa3-4d75-a3c3-d788f4c8b629)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xkrmvvbky2xzmkxf0whypkvplqpfsdyz-fwupd-1.1.1-installedTests
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xkrmvvbky2xzmkxf0whypkvplqpfsdyz-fwupd-1.1.1-installedTests
checking for references to /build in /nix/store/xkrmvvbky2xzmkxf0whypkvplqpfsdyz-fwupd-1.1.1-installedTests...
Wrapping program /nix/store/8kr8sy337m9xd9d1vxvz7r2y6gnbf65x-fwupd-1.1.1/bin/fwupdmgr
Wrapping program /nix/store/8kr8sy337m9xd9d1vxvz7r2y6gnbf65x-fwupd-1.1.1/bin/dfu-tool
Wrapping program /nix/store/8kr8sy337m9xd9d1vxvz7r2y6gnbf65x-fwupd-1.1.1/libexec/fwupd/fwupd
Wrapping program /nix/store/8kr8sy337m9xd9d1vxvz7r2y6gnbf65x-fwupd-1.1.1/libexec/fwupd/fwupdate
Wrapping program /nix/store/8kr8sy337m9xd9d1vxvz7r2y6gnbf65x-fwupd-1.1.1/libexec/fwupd/fwupdtool
/nix/store/8kr8sy337m9xd9d1vxvz7r2y6gnbf65x-fwupd-1.1.1
```
