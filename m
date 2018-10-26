From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.22 -> 1.23
Date: Fri, 26 Oct 2018 22:55:57 +0000
Message-ID: <49191.c433564308@nixpkgs.nixlore.dev>
In-Reply-To: <49191@nixpkgs.nixlore.dev>
References: <49191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49191#issuecomment-433564308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49191&attempt_id=7f4d9d6c-bd39-4751-b805-37b1a856a508)

Attempted: fakeroot

The following builds were skipped because they don't evaluate on x86_64-darwin: hylafaxplus

Partial log (click to expand)
```
libtool: install: /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c faked /nix/store/4cv9vjdnsb66xbm16k8lhiykmyzfh937-fakeroot-1.23/bin/faked
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fakeroot-1.23.drv-0/fakeroot-1.23'
make[1]: Leaving directory '/private/tmp/nix-build-fakeroot-1.23.drv-0/fakeroot-1.23'
post-installation fixup
gzipping man pages under /nix/store/4cv9vjdnsb66xbm16k8lhiykmyzfh937-fakeroot-1.23/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4cv9vjdnsb66xbm16k8lhiykmyzfh937-fakeroot-1.23/lib  /nix/store/4cv9vjdnsb66xbm16k8lhiykmyzfh937-fakeroot-1.23/bin
patching script interpreter paths in /nix/store/4cv9vjdnsb66xbm16k8lhiykmyzfh937-fakeroot-1.23
/nix/store/4cv9vjdnsb66xbm16k8lhiykmyzfh937-fakeroot-1.23
```
