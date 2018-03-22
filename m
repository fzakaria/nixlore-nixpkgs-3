From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsync: 2.0.1 -> 2.0.2
Date: Thu, 22 Mar 2018 22:46:32 +0000
Message-ID: <37667.c375482202@nixpkgs.nixlore.dev>
In-Reply-To: <37667@nixpkgs.nixlore.dev>
References: <37667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37667#issuecomment-375482202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37667&attempt_id=af9b4a1c-d991-43c0-95b8-c19d9b7f556b)

Attempted: librsync

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2
shrinking /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2/bin/rdiff
shrinking /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2/lib/librsync.so.2.0.2
gzipping man pages under /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2/lib  /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2/bin
patching script interpreter paths in /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2
checking for references to /build in /nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2...
/nix/store/zsamlrfyfqkyklk62kvl96am5ybawqk6-librsync-2.0.2
```
