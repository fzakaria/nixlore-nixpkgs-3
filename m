From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NDISWrapper
Date: Wed, 07 Nov 2018 21:51:09 +0000
Message-ID: <47998.c436790469@nixpkgs.nixlore.dev>
In-Reply-To: <47998@nixpkgs.nixlore.dev>
References: <47998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47998#issuecomment-436790469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47998&attempt_id=15a11f09-4a5e-4b04-b572-f30b4ee00338)

Attempted: linuxPackages.ndiswrapper

Partial log (click to expand)
```
shrinking /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79/lib/modules/4.14.79/misc/ndiswrapper.ko
wrong ELF type
gzipping man pages under /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79/lib  /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79/sbin
patching script interpreter paths in /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79
checking for references to /build in /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79...
wrong ELF type
moving /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79/sbin/* to /nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79/bin
/nix/store/jgdbj29bv03911wg9qv9jj1v7gs27qmf-ndiswrapper-1.62-pre-4.14.79
```
