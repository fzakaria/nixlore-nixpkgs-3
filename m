From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.3 -> 3.5.4
Date: Wed, 02 May 2018 21:26:12 +0000
Message-ID: <39885.c386126641@nixpkgs.nixlore.dev>
In-Reply-To: <39885@nixpkgs.nixlore.dev>
References: <39885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39885#issuecomment-386126641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39885&attempt_id=2f23e8ff-c708-4a39-b5e1-0a2d6611034f)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libsass-3.5.4.drv-0/libsass-3.5.4'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libsass-3.5.4.drv-0/libsass-3.5.4'
make[1]: Leaving directory '/private/tmp/nix-build-libsass-3.5.4.drv-0/libsass-3.5.4'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/617gz7jh9w9bk1g2njmsmch4h44xpvmj-libsass-3.5.4/lib
patching script interpreter paths in /nix/store/617gz7jh9w9bk1g2njmsmch4h44xpvmj-libsass-3.5.4
/nix/store/617gz7jh9w9bk1g2njmsmch4h44xpvmj-libsass-3.5.4
```
