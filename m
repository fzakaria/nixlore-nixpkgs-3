From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Sun, 14 Oct 2018 18:11:37 +0000
Message-ID: <48427.c429648681@nixpkgs.nixlore.dev>
In-Reply-To: <48427@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#issuecomment-429648681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48427&attempt_id=1e947921-754e-4eae-b283-3b2904b1ff77)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x279l2i7j004sqk94lpkpv32rsjzkrg6-fwupd-1.1.1-installedTests
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x279l2i7j004sqk94lpkpv32rsjzkrg6-fwupd-1.1.1-installedTests
checking for references to /build in /nix/store/x279l2i7j004sqk94lpkpv32rsjzkrg6-fwupd-1.1.1-installedTests...
Wrapping program /nix/store/1x7m5bwdjld3brv09qqmwx4a50ca5w33-fwupd-1.1.1/bin/fwupdmgr
Wrapping program /nix/store/1x7m5bwdjld3brv09qqmwx4a50ca5w33-fwupd-1.1.1/bin/dfu-tool
Wrapping program /nix/store/1x7m5bwdjld3brv09qqmwx4a50ca5w33-fwupd-1.1.1/libexec/fwupd/fwupd
Wrapping program /nix/store/1x7m5bwdjld3brv09qqmwx4a50ca5w33-fwupd-1.1.1/libexec/fwupd/fwupdate
Wrapping program /nix/store/1x7m5bwdjld3brv09qqmwx4a50ca5w33-fwupd-1.1.1/libexec/fwupd/fwupdtool
/nix/store/1x7m5bwdjld3brv09qqmwx4a50ca5w33-fwupd-1.1.1
```
