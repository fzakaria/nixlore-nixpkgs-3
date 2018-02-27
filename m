From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmaxminddb: 1.2.0 -> 1.3.2
Date: Tue, 27 Feb 2018 05:44:18 +0000
Message-ID: <35784.c368754648@nixpkgs.nixlore.dev>
In-Reply-To: <35784@nixpkgs.nixlore.dev>
References: <35784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35784#issuecomment-368754648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35784&attempt_id=1b248158-2d44-4889-ae0c-e181e2714dc1)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2/include'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 include/maxminddb_config.h '/nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2/include'
make[2]: Leaving directory '/private/tmp/nix-build-libmaxminddb-1.3.2.drv-0/libmaxminddb-1.3.2'
make[1]: Leaving directory '/private/tmp/nix-build-libmaxminddb-1.3.2.drv-0/libmaxminddb-1.3.2'
post-installation fixup
gzipping man pages under /nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2/lib  /nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2/bin
patching script interpreter paths in /nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2
/nix/store/sdvg8q93ngnsj76qsdd5dkrbmnc96r0f-libmaxminddb-1.3.2
```
