From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: 8.13 -> 8.14
Date: Sat, 10 Nov 2018 06:54:16 +0000
Message-ID: <50133.c437563393@nixpkgs.nixlore.dev>
In-Reply-To: <50133@nixpkgs.nixlore.dev>
References: <50133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50133#issuecomment-437563393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50133&attempt_id=b98fac63-b5e0-4675-a034-fca6285840cd)

Attempted: checkstyle

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/64myax1y8jr1944bzm876i3chl3vck04-checkstyle-8.14
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/64myax1y8jr1944bzm876i3chl3vck04-checkstyle-8.14/bin
patching script interpreter paths in /nix/store/64myax1y8jr1944bzm876i3chl3vck04-checkstyle-8.14
checking for references to /build in /nix/store/64myax1y8jr1944bzm876i3chl3vck04-checkstyle-8.14...
/nix/store/64myax1y8jr1944bzm876i3chl3vck04-checkstyle-8.14
```
