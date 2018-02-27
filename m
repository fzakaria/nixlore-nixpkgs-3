From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkate: 0.3.8 -> 0.4.1
Date: Tue, 27 Feb 2018 05:42:27 +0000
Message-ID: <35779.c368754367@nixpkgs.nixlore.dev>
In-Reply-To: <35779@nixpkgs.nixlore.dev>
References: <35779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35779#issuecomment-368754367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35779&attempt_id=73590026-79bd-494c-ab42-6ecf023c2826)

Partial log (click to expand)
```
done
test -z "/nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1/share/man/man1" || /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p "/nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1/share/man/man1"
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 man/kateenc.1 man/katedec.1 man/katalyzer.1 man/KateDJ.1 '/nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-libkate-0.4.1.drv-0/libkate-0.4.1/doc'
make[1]: Leaving directory '/private/tmp/nix-build-libkate-0.4.1.drv-0/libkate-0.4.1/doc'
post-installation fixup
gzipping man pages under /nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1/lib  /nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1/bin
patching script interpreter paths in /nix/store/b87v264k7mqishrpbxb025isqi1lr5gl-libkate-0.4.1
```
