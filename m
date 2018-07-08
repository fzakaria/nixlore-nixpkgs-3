From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.sip: 4.19.6 -> 4.19.8
Date: Sun, 08 Jul 2018 22:48:52 +0000
Message-ID: <42917.c403323361@nixpkgs.nixlore.dev>
In-Reply-To: <42917@nixpkgs.nixlore.dev>
References: <42917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42917#issuecomment-403323361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42917&attempt_id=1fb27dc5-60d8-42d1-9279-05bbe11f5991)

Attempted: python27Packages.sip, python36Packages.sip

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8
shrinking /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8/lib/python3.6/site-packages/sip.so
shrinking /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8/bin/sip
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8/lib  /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8/bin
patching script interpreter paths in /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8
checking for references to /build in /nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8...
/nix/store/ayy33qrp654nwby2mwqps3hcgah79wp8-python2.7-sip-4.19.8
/nix/store/n3qwqc6v66czhkjxzih0whcwdxywfmv0-python3.6-sip-4.19.8
```
