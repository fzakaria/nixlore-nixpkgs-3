From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: re-enable python utilities
Date: Sat, 12 May 2018 22:54:45 +0000
Message-ID: <39022.c388588870@nixpkgs.nixlore.dev>
In-Reply-To: <39022@nixpkgs.nixlore.dev>
References: <39022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39022#issuecomment-388588870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39022&attempt_id=9977cb89-51f3-4095-84cb-2137eab33d6c)

Attempted: fwupd, fwupdate

Partial log (click to expand)
```
gzipping man pages under /nix/store/b7jlvs2x2klbs60yrmwfn3mgp994r51g-fwupd-1.0.5-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b7jlvs2x2klbs60yrmwfn3mgp994r51g-fwupd-1.0.5-man
checking for references to /build in /nix/store/b7jlvs2x2klbs60yrmwfn3mgp994r51g-fwupd-1.0.5-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/an297fp95ryzkwxb68an2k989w0qzk8m-fwupd-1.0.5-installedTests
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/an297fp95ryzkwxb68an2k989w0qzk8m-fwupd-1.0.5-installedTests
checking for references to /build in /nix/store/an297fp95ryzkwxb68an2k989w0qzk8m-fwupd-1.0.5-installedTests...
/nix/store/nlwi8zg9y6y70vvg4yj01sw7pm5378r2-fwupd-1.0.5
/nix/store/1wph11x4qd2m1jxrzxm4xh0vw522iqpr-fwupdate-10
```
