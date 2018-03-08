From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fping: 3.16 -> 4.0
Date: Thu, 08 Mar 2018 15:00:49 +0000
Message-ID: <36521.c371512464@nixpkgs.nixlore.dev>
In-Reply-To: <36521@nixpkgs.nixlore.dev>
References: <36521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36521#issuecomment-371512464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36521&attempt_id=83c957bf-5e59-4582-83e1-4ab8e322c984)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0
shrinking /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0/sbin/fping
gzipping man pages under /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0/sbin
patching script interpreter paths in /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0
checking for references to /build in /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0...
moving /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0/sbin/* to /nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0/bin
/nix/store/b0a32vj50v54gbsfy1lqv79hjdcqs822-fping-4.0
```
