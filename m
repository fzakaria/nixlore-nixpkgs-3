From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.1 -> 3.6.2
Date: Fri, 17 Aug 2018 03:36:20 +0000
Message-ID: <45175.c413748339@nixpkgs.nixlore.dev>
In-Reply-To: <45175@nixpkgs.nixlore.dev>
References: <45175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45175#issuecomment-413748339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45175&attempt_id=db131e81-c6da-4b0f-8dc4-4c18821cd331)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/sbin/setpci
shrinking /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/sbin/lspci
shrinking /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/lib/libpci.so.3.6.2
gzipping man pages under /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/lib  /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/sbin
patching script interpreter paths in /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2
checking for references to /build in /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2...
moving /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/sbin/* to /nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2/bin
/nix/store/26l6jxf5pp9b3a56vmml734bjwhvp16k-pciutils-3.6.2
```
