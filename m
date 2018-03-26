From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: apply upstream patches to fix w/musl
Date: Mon, 26 Mar 2018 19:10:41 +0000
Message-ID: <37884.c376278498@nixpkgs.nixlore.dev>
In-Reply-To: <37884@nixpkgs.nixlore.dev>
References: <37884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37884#issuecomment-376278498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37884&attempt_id=f82219ac-a086-40a3-84d8-6118a9b07921)

Attempted: nilfs-utils

Partial log (click to expand)
```
shrinking /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/lib/libnilfscleaner.so.0.1.0
shrinking /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/lib/libnilfsgc.so.0.2.1
shrinking /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/lib/libnilfs.so.0.2.4
gzipping man pages under /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/lib  /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/bin  /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/sbin
patching script interpreter paths in /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7
checking for references to /build in /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7...
moving /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/sbin/* to /nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7/bin
/nix/store/blnr3vc3hiw2ykiwvd42fr3khm5jbf85-nilfs-utils-2.2.7
```
