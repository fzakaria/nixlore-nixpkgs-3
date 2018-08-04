From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: bugfix updates
Date: Sat, 04 Aug 2018 17:58:26 +0000
Message-ID: <44466.c410466860@nixpkgs.nixlore.dev>
In-Reply-To: <44466@nixpkgs.nixlore.dev>
References: <44466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44466#issuecomment-410466860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44466&attempt_id=b32c1989-44c5-4afb-bd5a-ba28d56d0ec7)

Attempted: exiv2

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx9hgbkha2zmmz2mn1wjj2isshsa4qc0-exiv2-0.26.2018.06.09/lib  /nix/store/dx9hgbkha2zmmz2mn1wjj2isshsa4qc0-exiv2-0.26.2018.06.09/bin
patching script interpreter paths in /nix/store/dx9hgbkha2zmmz2mn1wjj2isshsa4qc0-exiv2-0.26.2018.06.09
checking for references to /build in /nix/store/dx9hgbkha2zmmz2mn1wjj2isshsa4qc0-exiv2-0.26.2018.06.09...
shrinking RPATHs of ELF executables and libraries in /nix/store/q15qy4lr7q844g0kgwxnrwbgg91zgc2x-exiv2-0.26.2018.06.09-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q15qy4lr7q844g0kgwxnrwbgg91zgc2x-exiv2-0.26.2018.06.09-dev/lib
patching script interpreter paths in /nix/store/q15qy4lr7q844g0kgwxnrwbgg91zgc2x-exiv2-0.26.2018.06.09-dev
checking for references to /build in /nix/store/q15qy4lr7q844g0kgwxnrwbgg91zgc2x-exiv2-0.26.2018.06.09-dev...
/nix/store/dx9hgbkha2zmmz2mn1wjj2isshsa4qc0-exiv2-0.26.2018.06.09
```
