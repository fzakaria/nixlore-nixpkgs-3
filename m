From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.2 -> 1.3
Date: Wed, 04 Jul 2018 03:41:27 +0000
Message-ID: <42971.c402354275@nixpkgs.nixlore.dev>
In-Reply-To: <42971@nixpkgs.nixlore.dev>
References: <42971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42971#issuecomment-402354275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42971&attempt_id=8f072be4-e717-4a24-9abf-96dcc29503cd)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3
gzipping man pages under /nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3/bin
patching script interpreter paths in /nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3
/nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3...
wrapping `/nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3/bin/pdd'...
/nix/store/441did71njx1aqfq4fybpzn9dfl9mjsq-pdd-1.3
```
