From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: 2.17 -> 2.18
Date: Tue, 19 Jun 2018 21:39:46 +0000
Message-ID: <42277.c398555094@nixpkgs.nixlore.dev>
In-Reply-To: <42277@nixpkgs.nixlore.dev>
References: <42277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42277#issuecomment-398555094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42277&attempt_id=6c5ddf1d-885b-4294-a300-c92d71f3e274)

Attempted: doclifter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18
gzipping man pages under /nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18/bin
patching script interpreter paths in /nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18
/nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18/bin/manlifter: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python2"
/nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18/bin/doclifter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18...
/nix/store/qzimyzp6c58i4jmqkmijzicyxzbn3j0x-doclifter-2.18
```
