From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.32 -> 5.33
Date: Tue, 17 Apr 2018 12:27:46 +0000
Message-ID: <39063.c381974193@nixpkgs.nixlore.dev>
In-Reply-To: <39063@nixpkgs.nixlore.dev>
References: <39063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39063#issuecomment-381974193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39063&attempt_id=9bf434ff-c017-4dc0-b5e8-ef7b5e747857)

Attempted: file

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-file-5.33.drv-0/file-5.33'
make[1]: Leaving directory '/private/tmp/nix-build-file-5.33.drv-0/file-5.33'
post-installation fixup
gzipping man pages under /nix/store/inb4p6wxx717xg6ixjwli46z12x3w29p-file-5.33/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/inb4p6wxx717xg6ixjwli46z12x3w29p-file-5.33/lib  /nix/store/inb4p6wxx717xg6ixjwli46z12x3w29p-file-5.33/bin
patching script interpreter paths in /nix/store/inb4p6wxx717xg6ixjwli46z12x3w29p-file-5.33
/nix/store/inb4p6wxx717xg6ixjwli46z12x3w29p-file-5.33
```
