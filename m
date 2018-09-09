From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl/zfs: 0.7.9 -> 0.7.10
Date: Sun, 09 Sep 2018 21:13:51 +0000
Message-ID: <46426.c419745448@nixpkgs.nixlore.dev>
In-Reply-To: <46426@nixpkgs.nixlore.dev>
References: <46426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46426#issuecomment-419745448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46426&attempt_id=6a657f7b-6142-4045-a559-e127af072d56)

Attempted: linuxPackages_latest.zfs

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6/zfs-0.7.10/4.18.6'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6/lib  /nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6/libexec
patching script interpreter paths in /nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6
checking for references to /build in /nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6...
/nix/store/fkgjcic0xlbnfv0zm5h1pxyh4maybi9m-zfs-kernel-0.7.10-4.18.6
```
