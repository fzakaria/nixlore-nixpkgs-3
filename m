From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.0.2 -> 3.1.7
Date: Fri, 09 Mar 2018 19:56:01 +0000
Message-ID: <36687.c371928258@nixpkgs.nixlore.dev>
In-Reply-To: <36687@nixpkgs.nixlore.dev>
References: <36687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36687#issuecomment-371928258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36687&attempt_id=affd0159-e828-4ee5-8252-d89e9de9bf85)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7
shrinking /nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7/bin/shairport-sync
gzipping man pages under /nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7/bin
patching script interpreter paths in /nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7
checking for references to /build in /nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7...
/nix/store/6j8sggsmdjk5zvis9qqmkwvwpr29rsl4-shairport-sync-3.1.7
```
