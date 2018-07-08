From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.13 -> 1.6.14
Date: Sun, 08 Jul 2018 11:20:23 +0000
Message-ID: <43199.c403280653@nixpkgs.nixlore.dev>
In-Reply-To: <43199@nixpkgs.nixlore.dev>
References: <43199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43199#issuecomment-403280653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43199&attempt_id=041a5963-bc04-4c41-94fe-eeb975184d9b)

Attempted: focuswriter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14
shrinking /nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14/bin/focuswriter
gzipping man pages under /nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14/bin
patching script interpreter paths in /nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14
checking for references to /build in /nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/11ggpdr83q3471x3mibq23ahpykimg6g-focuswriter-1.6.14
```
