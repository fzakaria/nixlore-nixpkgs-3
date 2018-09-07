From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.4 -> 5.13.5
Date: Fri, 07 Sep 2018 22:50:52 +0000
Message-ID: <46335.c419586636@nixpkgs.nixlore.dev>
In-Reply-To: <46335@nixpkgs.nixlore.dev>
References: <46335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46335#issuecomment-419586636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46335&attempt_id=f3700487-8352-4079-bc47-dae9e01f269b)

Attempted: plasma5

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5
shrinking /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5/bin/kmenuedit
shrinking /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5/lib/libkdeinit5_kmenuedit.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5/lib  /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5/bin
patching script interpreter paths in /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5
checking for references to /build in /nix/store/jw8ypz13lgfikphxml7sw63isxy3czvq-kmenuedit-5.13.5...
postPatchMkspecs
postPatchMkspecs
```
