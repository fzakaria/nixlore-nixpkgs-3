From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.2 -> 3.5.3
Date: Thu, 26 Apr 2018 10:55:15 +0000
Message-ID: <39539.c384597654@nixpkgs.nixlore.dev>
In-Reply-To: <39539@nixpkgs.nixlore.dev>
References: <39539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39539#issuecomment-384597654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39539&attempt_id=60dbf459-bbcf-4c7f-a1ba-e2b823f1d497)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libsass-3.5.3.drv-0/libsass-3.5.3'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libsass-3.5.3.drv-0/libsass-3.5.3'
make[1]: Leaving directory '/private/tmp/nix-build-libsass-3.5.3.drv-0/libsass-3.5.3'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/68ib3knm211662gi338friz109s2blsn-libsass-3.5.3/lib
patching script interpreter paths in /nix/store/68ib3knm211662gi338friz109s2blsn-libsass-3.5.3
/nix/store/68ib3knm211662gi338friz109s2blsn-libsass-3.5.3
```
