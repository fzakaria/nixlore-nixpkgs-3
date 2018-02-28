From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uid_wrapper: 1.2.0 -> 1.2.4
Date: Wed, 28 Feb 2018 17:58:26 +0000
Message-ID: <36074.c369326237@nixpkgs.nixlore.dev>
In-Reply-To: <36074@nixpkgs.nixlore.dev>
References: <36074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36074#issuecomment-369326237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36074&attempt_id=c773c6d0-a284-4205-ba1e-a69006cddc45)

Partial log (click to expand)
```
-- Installing: /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4/share/man/man1/uid_wrapper.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4
shrinking /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4/lib/libuid_wrapper.so.0.0.6
gzipping man pages under /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4/lib
patching script interpreter paths in /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4
checking for references to /build in /nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4...
/nix/store/72cvgr3xrb3pmkcnw55fn4i9l6rj1qz0-uid_wrapper-1.2.4
```
