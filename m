From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Sat, 10 Mar 2018 03:25:43 +0000
Message-ID: <36721.c371998897@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-371998897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36721&attempt_id=b26df7fe-216d-49b7-8dd5-1a872e3a58f4)

Partial log (click to expand)
```
-- Installing: /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7/bin/x265
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7
shrinking /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7/bin/x265
shrinking /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7/lib/libx265.so.151
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7/lib  /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7/bin 
patching script interpreter paths in /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7
checking for references to /tmp/nix-build-x265-2.7.drv-0 in /nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7...
/nix/store/9a79lv22la6mhsrk4q2f9c1mblf2dp5c-x265-2.7
```
