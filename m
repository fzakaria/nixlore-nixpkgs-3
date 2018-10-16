From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.7 -> 3.7.1
Date: Tue, 16 Oct 2018 04:28:49 +0000
Message-ID: <48508.c430096861@nixpkgs.nixlore.dev>
In-Reply-To: <48508@nixpkgs.nixlore.dev>
References: <48508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48508#issuecomment-430096861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48508&attempt_id=a5d5000c-884d-4890-8285-b3ccdb90ea59)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1
gzipping man pages under /nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1/bin
patching script interpreter paths in /nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1
/nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1...
/nix/store/4mpvsn1zwjdjcrqym0sw80kjwghhr7sl-googler-3.7.1
```
