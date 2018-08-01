From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.33 -> 5.34
Date: Wed, 01 Aug 2018 07:34:11 +0000
Message-ID: <44295.c409479331@nixpkgs.nixlore.dev>
In-Reply-To: <44295@nixpkgs.nixlore.dev>
References: <44295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44295#issuecomment-409479331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44295&attempt_id=73ef5dec-43e3-48ed-bb41-940197af3336)

Attempted: file

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-file-5.34.drv-0/file-5.34'
make[1]: Leaving directory '/private/tmp/nix-build-file-5.34.drv-0/file-5.34'
post-installation fixup
gzipping man pages under /nix/store/6jyza5jbwwyh4rk7r0kzxdd5p7jb4wsz-file-5.34/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jyza5jbwwyh4rk7r0kzxdd5p7jb4wsz-file-5.34/lib  /nix/store/6jyza5jbwwyh4rk7r0kzxdd5p7jb4wsz-file-5.34/bin
patching script interpreter paths in /nix/store/6jyza5jbwwyh4rk7r0kzxdd5p7jb4wsz-file-5.34
/nix/store/6jyza5jbwwyh4rk7r0kzxdd5p7jb4wsz-file-5.34
```
