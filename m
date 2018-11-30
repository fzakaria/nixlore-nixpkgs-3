From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Fri, 30 Nov 2018 21:09:39 +0000
Message-ID: <48519.c443340244@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-443340244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=3040feaf-02b1-461e-bad7-09326239d950)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3j6lnhncma5a5zd2irz5pzcrmjzarlpn-fwupd-1.2.1-installedTests
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3j6lnhncma5a5zd2irz5pzcrmjzarlpn-fwupd-1.2.1-installedTests
checking for references to /build/ in /nix/store/3j6lnhncma5a5zd2irz5pzcrmjzarlpn-fwupd-1.2.1-installedTests...
Wrapping program /nix/store/vxcp502g1r6vjjh0kz0hdp81s2qfgk5k-fwupd-1.2.1/bin/dfu-tool
Wrapping program /nix/store/vxcp502g1r6vjjh0kz0hdp81s2qfgk5k-fwupd-1.2.1/bin/fwupdmgr
Wrapping program /nix/store/vxcp502g1r6vjjh0kz0hdp81s2qfgk5k-fwupd-1.2.1/libexec/fwupd/fwupdate
Wrapping program /nix/store/vxcp502g1r6vjjh0kz0hdp81s2qfgk5k-fwupd-1.2.1/libexec/fwupd/fwupd
Wrapping program /nix/store/vxcp502g1r6vjjh0kz0hdp81s2qfgk5k-fwupd-1.2.1/libexec/fwupd/fwupdtool
/nix/store/vxcp502g1r6vjjh0kz0hdp81s2qfgk5k-fwupd-1.2.1
```
