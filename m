From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.1.2 -> 1.1.4
Date: Sat, 10 Nov 2018 04:39:31 +0000
Message-ID: <50121.c437557812@nixpkgs.nixlore.dev>
In-Reply-To: <50121@nixpkgs.nixlore.dev>
References: <50121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50121#issuecomment-437557812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50121&attempt_id=819fbf28-a200-4cb4-af3b-f643c880b5e9)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2sdvlcgw1qwfqn2xvhn65xmfsd5caa0j-fwupd-1.1.4-installedTests
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2sdvlcgw1qwfqn2xvhn65xmfsd5caa0j-fwupd-1.1.4-installedTests
checking for references to /build in /nix/store/2sdvlcgw1qwfqn2xvhn65xmfsd5caa0j-fwupd-1.1.4-installedTests...
Wrapping program /nix/store/qjdp4gjdx8yb13gg1xmc5j8i9n9bf0xk-fwupd-1.1.4/bin/dfu-tool
Wrapping program /nix/store/qjdp4gjdx8yb13gg1xmc5j8i9n9bf0xk-fwupd-1.1.4/bin/fwupdmgr
Wrapping program /nix/store/qjdp4gjdx8yb13gg1xmc5j8i9n9bf0xk-fwupd-1.1.4/libexec/fwupd/fwupdate
Wrapping program /nix/store/qjdp4gjdx8yb13gg1xmc5j8i9n9bf0xk-fwupd-1.1.4/libexec/fwupd/fwupd
Wrapping program /nix/store/qjdp4gjdx8yb13gg1xmc5j8i9n9bf0xk-fwupd-1.1.4/libexec/fwupd/fwupdtool
/nix/store/qjdp4gjdx8yb13gg1xmc5j8i9n9bf0xk-fwupd-1.1.4
```
