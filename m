From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.4.9 -> 3.5.1
Date: Wed, 14 Mar 2018 23:22:13 +0000
Message-ID: <37039.c373207619@nixpkgs.nixlore.dev>
In-Reply-To: <37039@nixpkgs.nixlore.dev>
References: <37039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37039#issuecomment-373207619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37039&attempt_id=8b3c1e5d-5c5d-46ea-9247-9982065ccd96)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libsass-3.5.1.drv-0/libsass-3.5.1'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libsass-3.5.1.drv-0/libsass-3.5.1'
make[1]: Leaving directory '/private/tmp/nix-build-libsass-3.5.1.drv-0/libsass-3.5.1'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5grnhkfm4k2zih8vmczdsd1npf8yj5nx-libsass-3.5.1/lib
patching script interpreter paths in /nix/store/5grnhkfm4k2zih8vmczdsd1npf8yj5nx-libsass-3.5.1
/nix/store/5grnhkfm4k2zih8vmczdsd1npf8yj5nx-libsass-3.5.1
```
