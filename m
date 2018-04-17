From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.7 -> 2.4.8
Date: Tue, 17 Apr 2018 09:52:40 +0000
Message-ID: <39051.c381927740@nixpkgs.nixlore.dev>
In-Reply-To: <39051@nixpkgs.nixlore.dev>
References: <39051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39051#issuecomment-381927740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39051&attempt_id=2155a2dc-1207-499a-8baf-dd8d40e22082)

Attempted: geoclue2

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94izsg39mjz2f8z4wp0z4i2kxpwj8gv4-geoclue-2.4.8/lib  /nix/store/94izsg39mjz2f8z4wp0z4i2kxpwj8gv4-geoclue-2.4.8/libexec
patching script interpreter paths in /nix/store/94izsg39mjz2f8z4wp0z4i2kxpwj8gv4-geoclue-2.4.8
checking for references to /build in /nix/store/94izsg39mjz2f8z4wp0z4i2kxpwj8gv4-geoclue-2.4.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/6nqw7fs7z3w120snnn6ia4xbf9ayggdy-geoclue-2.4.8-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nqw7fs7z3w120snnn6ia4xbf9ayggdy-geoclue-2.4.8-dev/lib
patching script interpreter paths in /nix/store/6nqw7fs7z3w120snnn6ia4xbf9ayggdy-geoclue-2.4.8-dev
checking for references to /build in /nix/store/6nqw7fs7z3w120snnn6ia4xbf9ayggdy-geoclue-2.4.8-dev...
/nix/store/94izsg39mjz2f8z4wp0z4i2kxpwj8gv4-geoclue-2.4.8
```
