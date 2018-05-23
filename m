From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: 1.4.2 -> 1.4.3
Date: Wed, 23 May 2018 04:18:43 +0000
Message-ID: <40960.c391215270@nixpkgs.nixlore.dev>
In-Reply-To: <40960@nixpkgs.nixlore.dev>
References: <40960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40960#issuecomment-391215270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40960&attempt_id=f81fed3b-a65e-4d6a-af23-306e6f3c562f)

Attempted: pg_repack

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-pg_repack-1.4.3.drv-0/source/lib'
make[1]: Entering directory '/private/tmp/nix-build-pg_repack-1.4.3.drv-0/source/regress'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/private/tmp/nix-build-pg_repack-1.4.3.drv-0/source/regress'
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyjxl3x3wvng00cf2yg6bxbd7h70hkpm-pg_repack-1.4.3/lib  /nix/store/pyjxl3x3wvng00cf2yg6bxbd7h70hkpm-pg_repack-1.4.3/bin
patching script interpreter paths in /nix/store/pyjxl3x3wvng00cf2yg6bxbd7h70hkpm-pg_repack-1.4.3
/nix/store/pyjxl3x3wvng00cf2yg6bxbd7h70hkpm-pg_repack-1.4.3
```
