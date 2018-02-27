From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keychain: 2.8.3 -> 2.8.5
Date: Tue, 27 Feb 2018 05:14:17 +0000
Message-ID: <35740.c368750033@nixpkgs.nixlore.dev>
In-Reply-To: <35740@nixpkgs.nixlore.dev>
References: <35740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35740#issuecomment-368750033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35740&attempt_id=8d6df443-f1ad-4433-9971-a5a858025efd)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5
gzipping man pages under /nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5/bin 
patching script interpreter paths in /nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5
/nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5/bin/.keychain-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-keychain-2.8.5.drv-0 in /nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5...
/nix/store/455vx6ibapfgpy0n34j3y0qpd53v2zn2-keychain-2.8.5
```
