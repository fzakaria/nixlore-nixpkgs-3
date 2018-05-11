From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hstr: 1.24 -> 1.25
Date: Fri, 11 May 2018 14:17:40 +0000
Message-ID: <40352.c388377182@nixpkgs.nixlore.dev>
In-Reply-To: <40352@nixpkgs.nixlore.dev>
References: <40352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40352#issuecomment-388377182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40352&attempt_id=90b02503-de03-4338-887f-159e7759d383)

Attempted: hstr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25
shrinking /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25/bin/hh
shrinking /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25/bin/hstr
gzipping man pages under /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25/bin
patching script interpreter paths in /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25
checking for references to /build in /nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25...
/nix/store/7z31mpl2b4dh98vvb04nx4hzrrh5k6ak-hstr-1.25
```
