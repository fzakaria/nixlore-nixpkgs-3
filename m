From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 18:19:09 +0000
Message-ID: <44933.c412361727@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412361727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=5ff87d7f-24c6-4482-84fb-82ce06d8fe87)

Attempted: borgbackup

Partial log (click to expand)
```
shrinking /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/lib/python3.6/site-packages/borg/chunker.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/lib/python3.6/site-packages/borg/crypto/low_level.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/lib  /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7
checking for references to /build in /nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7...
wrapping `/nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/bin/borg'...
wrapping `/nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7/bin/borgfs'...
/nix/store/557d4jsvfnalkzrmbs7bjq2jifhf1byh-borgbackup-1.1.7
```
