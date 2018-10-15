From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Mon, 15 Oct 2018 07:07:49 +0000
Message-ID: <48427.c429731813@nixpkgs.nixlore.dev>
In-Reply-To: <48427@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#issuecomment-429731813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48427&attempt_id=204ecdc0-1b90-400f-84c0-7da4bf3defa9)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lnnc6i16pa7m518n7bikfpsdawvn2kpw-fwupd-1.1.2-installedTests
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lnnc6i16pa7m518n7bikfpsdawvn2kpw-fwupd-1.1.2-installedTests
checking for references to /build in /nix/store/lnnc6i16pa7m518n7bikfpsdawvn2kpw-fwupd-1.1.2-installedTests...
Wrapping program /nix/store/5xx6009rzc21zbkag47ysrgrc6y2iyq2-fwupd-1.1.2/bin/fwupdmgr
Wrapping program /nix/store/5xx6009rzc21zbkag47ysrgrc6y2iyq2-fwupd-1.1.2/bin/dfu-tool
Wrapping program /nix/store/5xx6009rzc21zbkag47ysrgrc6y2iyq2-fwupd-1.1.2/libexec/fwupd/fwupdate
Wrapping program /nix/store/5xx6009rzc21zbkag47ysrgrc6y2iyq2-fwupd-1.1.2/libexec/fwupd/fwupd
Wrapping program /nix/store/5xx6009rzc21zbkag47ysrgrc6y2iyq2-fwupd-1.1.2/libexec/fwupd/fwupdtool
/nix/store/5xx6009rzc21zbkag47ysrgrc6y2iyq2-fwupd-1.1.2
```
